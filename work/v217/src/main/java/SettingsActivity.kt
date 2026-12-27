package io.github.usama6878786.hypervolumefine

import android.app.BroadcastOptions
import android.content.*
import android.media.AudioManager
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.*
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.ui.semantics.*
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.*
import kotlinx.coroutines.delay
import top.yukonga.miuix.kmp.basic.*
import top.yukonga.miuix.kmp.preference.SwitchPreference
import top.yukonga.miuix.kmp.theme.*
import top.yukonga.miuix.kmp.window.WindowDialog
import kotlin.math.roundToInt

private const val PREFIX = "volume_fine_"
private val defaults = mapOf("enabled" to 1,"show_number" to 1,"drag_haptic" to 0,"high_warning" to 1,
    "steps" to 0,"threshold" to 30,"fine" to 1,"coarse" to 4,"snap" to 2)
private const val MUSIC = AudioManager.STREAM_MUSIC

class SettingsActivity : ComponentActivity() {
    private val audio by lazy { getSystemService(AudioManager::class.java)!! }
    private val values = mutableStateMapOf<String,Int>()
    private var status by mutableStateOf("正在检查模块…")
    private var moduleVersion by mutableStateOf("")
    private var online by mutableStateOf(false)
    private var current by mutableIntStateOf(0)
    private var maximum by mutableIntStateOf(30)
    private var screenActive by mutableStateOf(false)
    private var generation = 0
    private fun limit(steps:Int) = (if(steps>0)steps else maximum).coerceIn(1,150)
    private fun read() {
        defaults.forEach { (key,default) ->
            values[key]=Settings.System.getInt(contentResolver,PREFIX+key,default)
        }
    }
    private fun poll(){
        maximum=audio.getStreamMaxVolume(MUSIC).coerceAtLeast(1)
        current=audio.getStreamVolume(MUSIC).coerceIn(0,maximum)
    }
    private fun send(action:String, data:Map<String,Int>, reset:Boolean=false, done:(String?)->Unit){
        val intent=Intent(packageName+"."+action).setPackage("android")
        data.forEach { (k,v)->intent.putExtra(PREFIX+k,v) }
        if(reset)intent.putExtra("clear_legacy_streams",true)
        val reply=object:BroadcastReceiver(){
            override fun onReceive(c:Context,i:Intent){
                if(!isDestroyed)done(if(resultCode==RESULT_OK)resultData.orEmpty() else null)
            }
        }
        try {
            if(Build.VERSION.SDK_INT>=34)sendOrderedBroadcast(intent,null,
                BroadcastOptions.makeBasic().setShareIdentityEnabled(true).toBundle(),reply,null,0,null,null)
            else sendOrderedBroadcast(intent,null,reply,null,0,null,null)
        } catch(e:RuntimeException){done(null)}
    }
    private var queryId=0
    private fun query(){
        val id=++queryId
        send("STATUS_51",emptyMap()){ msg ->
            if(id!=queryId || !screenActive)return@send
            online=!msg.isNullOrBlank()
            moduleVersion=msg.orEmpty().substringBefore("|").substringAfter("·","").trim()
            status=if(online)msg!!.substringAfter("|").trim().replace("外放补偿等待外放","外放补偿待命")
              else "请检查 LSPosed 中的系统框架和系统界面作用域，然后重启手机"
        }
    }
    private fun save(key:String?=null,value:Int=0){
        val change=(if(key==null)defaults else mapOf(key to value)).toMutableMap()
        val cap=limit(change["steps"]?:values.getValue("steps"))
        val threshold=change["threshold"]?:values.getValue("threshold")
        if(threshold !in 0..cap)change["threshold"]=threshold.coerceIn(0,cap)
        values.putAll(change)
        val request=++generation
        send("ACTION_CONFIG",change,key==null){ reply->
            if(reply==null){
                if(request==generation)read()
                Toast.makeText(this,"保存失败，请检查模块状态",Toast.LENGTH_SHORT).show()
            }else if(request==generation && (key==null || key=="steps" || key=="enabled"))
                Toast.makeText(this,"已保存，重启手机后生效",Toast.LENGTH_SHORT).show()
        }
    }
    override fun onResume(){
        super.onResume()
        poll();read();screenActive=true
    }
    override fun onPause(){screenActive=false;super.onPause()}
    override fun onCreate(savedInstanceState:Bundle?){
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        read();poll()
        setContent {
            val dark=isSystemInDarkTheme()
            val theme=remember(dark){ ThemeController(colorSchemeMode=ColorSchemeMode.System,isDark=dark) }
            MiuixTheme(controller=theme){
                LaunchedEffect(screenActive){
                    if(screenActive)while(true){poll(); delay(450)}
                }
                LaunchedEffect(screenActive){
                    if(screenActive)while(true){query();delay(5000)}
                }
                Page()
            }
        }
    }
    @Composable private fun Page(){
        val scroll=MiuixScrollBehavior()
        var confirm by remember { mutableStateOf(false) }
        val steps=values.getValue("steps")
        Scaffold(contentWindowInsets=WindowInsets(0,0,0,0),topBar={
            TopAppBar(title="音量细调",scrollBehavior=scroll)
        }){pad->
            LazyColumn(Modifier.fillMaxSize().padding(pad).nestedScroll(scroll.nestedScrollConnection),
                horizontalAlignment=Alignment.CenterHorizontally,
                contentPadding=PaddingValues(horizontal=12.dp,vertical=10.dp),
                verticalArrangement=Arrangement.spacedBy(12.dp)){
                item {
                    Group {
                        Column(Modifier.padding(horizontal=16.dp,vertical=16.dp)){
                            var drag by remember{ mutableStateOf<Int?>(null) }
                            Row(verticalAlignment=Alignment.CenterVertically){
                                Text("媒体音量",fontSize=17.sp,modifier=Modifier.weight(1f))
                                Text("${drag?:current} / $maximum 档",fontSize=17.sp,color=MiuixTheme.colorScheme.primary,
                                    fontWeight=FontWeight.Medium)
                            }
                            Spacer(Modifier.height(8.dp))
                            Row(verticalAlignment=Alignment.CenterVertically,horizontalArrangement=Arrangement.spacedBy(8.dp)){
                                Step(false,"降低媒体音量"){ audio.adjustStreamVolume(MUSIC,-1,1);poll() }
                                Slider(value=(drag?:current).toFloat(),valueRange=0f..maximum.toFloat(),
                                    modifier=Modifier.weight(1f).semantics{contentDescription="媒体音量"},
                                    height=28.dp,onValueChange={drag=it.roundToInt()},
                                    onValueChangeFinished={
                                        drag?.let{audio.setStreamVolume(MUSIC,it,0)}
                                        drag=null;poll()
                                    })
                                Step(true,"提高媒体音量"){ audio.adjustStreamVolume(MUSIC,1,1);poll() }
                            }
                        }
                    }
                }
                item { Section("系统集成") }
                item {
                    Group {
                        Toggle("enabled","启用模块","重启后生效，关闭后恢复系统音量控制")
                        Toggle("show_number","面板显示档位","在系统音量条上显示数字")
                        Toggle("drag_haptic","拖动振动","拖动系统音量条时提供触感反馈")
                        Toggle("high_warning","高音量警告","超过安全档位时提醒，降回或切换耳机后重新提醒")
                    }
                }
                item { Section("媒体档位与步进") }
                item {
                    Group {
                        SwitchPreference(title="自定义媒体档位",summary="当前生效 $maximum 档，更改后需重启",
                            checked=steps>0,onCheckedChange={save("steps",if(it)maximum.coerceIn(15,150) else 0)})
                        if(steps>0)Control("steps","媒体总档位",15,150,5)
                    }
                }
                item {
                    Group {
                        Control("threshold","低音量分界",0,limit(steps),10)
                        Control("fine","低音量步进",1,6)
                        Control("coarse","高音量步进",1,8)
                        Control("snap","滑条吸附",1,10)
                    }
                }
                item { Section("运行状态") }
                item {
                    Group {
                        Column(Modifier.fillMaxWidth().clickable{query()}.padding(16.dp)){
                            Row(verticalAlignment=Alignment.CenterVertically){
                                Box(Modifier.size(8.dp).background(if(online)Color(0xff31bd69) else Color(0xffed9635),CircleShape))
                                Spacer(Modifier.width(8.dp))
                                Text(if(online)"模块在线  $moduleVersion" else "模块未响应",fontSize=17.sp,modifier=Modifier.weight(1f))
                                Text("应用 2.12.7",color=MiuixTheme.colorScheme.onSurfaceSecondary,fontSize=14.sp)
                            }
                            Spacer(Modifier.height(6.dp))
                            Text(status,fontSize=14.sp,color=MiuixTheme.colorScheme.onSurfaceSecondary)
                        }
                    }
                }
                item {
                    TextButton(text="恢复默认设置",modifier=Modifier.widthIn(max=600.dp).fillMaxWidth(),onClick={confirm=true})
                    Spacer(Modifier.navigationBarsPadding().height(16.dp))
                }
            }
        }
        WindowDialog(show=confirm,title="恢复默认设置？",summary="将重置档位、步进和开关设置，重启手机后完全生效。",
            onDismissRequest={confirm=false}){
            Row(horizontalArrangement=Arrangement.spacedBy(12.dp)){
                TextButton(text="取消",modifier=Modifier.weight(1f),onClick={confirm=false})
                TextButton(text="恢复",modifier=Modifier.weight(1f),onClick={confirm=false;save()})
            }
        }
    }
    @Composable private fun Group(body:@Composable ()->Unit){
        Card(modifier=Modifier.widthIn(max=600.dp).fillMaxWidth()){Column{body()}}
    }
    @Composable private fun Section(label:String){
        Text(label,modifier=Modifier.widthIn(max=600.dp).fillMaxWidth().padding(start=16.dp,top=8.dp),
            fontSize=14.sp,color=MiuixTheme.colorScheme.onSurfaceVariantSummary)
    }
    @Composable private fun Toggle(key:String,title:String,summary:String){
        SwitchPreference(title=title,summary=summary,checked=values[key]==1,onCheckedChange={save(key,if(it)1 else 0)})
    }
    @Composable private fun Step(plus:Boolean,label:String,action:()->Unit){
        Box(Modifier.size(44.dp).clip(CircleShape).clickable(role=Role.Button,onClick=action)
            .semantics{contentDescription=label},contentAlignment=Alignment.Center){
            Text(if(plus)"+" else "−",fontSize=25.sp,color=MiuixTheme.colorScheme.primary)
        }
    }
    @Composable private fun Control(key:String,title:String,min:Int,max:Int,interval:Int=1){
        val actual=values.getValue(key).coerceIn(min,max)
        var drag by remember(actual,max){mutableStateOf<Int?>(null)}
        val n=drag?:actual
        Column(Modifier.padding(horizontal=16.dp,vertical=10.dp)){
            Row(verticalAlignment=Alignment.CenterVertically){
                Text(title,modifier=Modifier.weight(1f),fontSize=17.sp)
                Text(if(key=="snap"&&n==1)"关闭" else "$n 档",fontSize=16.sp,color=MiuixTheme.colorScheme.primary)
            }
            Row(verticalAlignment=Alignment.CenterVertically,horizontalArrangement=Arrangement.spacedBy(8.dp)){
                Step(false,"减少$title"){if(n>min)save(key,n-1)}
                Slider(value=n.toFloat(),valueRange=min.toFloat()..max.toFloat(),
                    modifier=Modifier.weight(1f).semantics{contentDescription=title},height=24.dp,
                    onValueChange={drag=if(it>=max-0.5f)max else (min+((it-min)/interval).roundToInt()*interval).coerceIn(min,max)},
                    onValueChangeFinished={drag?.let{if(it!=actual)save(key,it)};drag=null})
                Step(true,"增加$title"){if(n<max)save(key,n+1)}
            }
        }
    }
}

