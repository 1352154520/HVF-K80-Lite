package io.github.usama6878786.hypervolumefine;
import android.app.*;
import android.content.*;
import android.os.*;
import android.util.Log;
import android.media.*;
import java.util.concurrent.atomic.AtomicInteger;
import java.io.*;
import java.lang.reflect.*;
import java.security.MessageDigest;
import java.util.*;

public final class Health {
    static final String QUERY="io.github.usama6878786.hypervolumefine.STATUS_51";
    static final String TAG="HVFStatus";
    static volatile boolean warning,failed;
    static volatile String compatibility;
    static volatile boolean verified;
    private static final AtomicInteger epoch=new AtomicInteger();
    private static int seenEpoch, acknowledgedDevice;
    private static volatile int boot=-2;
    private static volatile boolean monitoring;
    private static String lastStatus;
    public static boolean ready(){
        try {
            return Class.forName("android.os.ServiceManager").getMethod("checkService",String.class)
                .invoke(null,"activity")!=null;
        } catch(Throwable ignored){ return SystemClock.elapsedRealtime()>15000; }
    }
    // Keep the logical range and mixer mapping consistent until the next system_server.
    public static synchronized int pin(boolean enabled,int steps,Map<?,?> values){
        if(boot==-2 && (values.containsKey("volume_fine_enabled") || values.containsKey("volume_fine_steps"))){
            boot=enabled?steps:-1;
            Log.i(TAG,"Boot enabled="+enabled+" requested="+steps);
        }
        return boot==-2?0:boot;
    }
    public static boolean enabled(){return boot>=0;}
    private static int lastReported=-1;
    // The stream range is already logical when A2DP restores its saved index.
    // AVRCP capability can still be unknown during that first safety check.
    public static int a2dpLimit(int raw,int maxIndex,int logical,boolean absolute){
        if(!enabled() || raw!=200 || maxIndex%10!=0)return raw;
        int steps=maxIndex/10;
        if(steps<15 || steps>150)return raw;
        if(!absolute && (!verified || steps!=logical || steps!=boot))return raw;
        int scaled=raw*steps/30;
        if(!absolute && scaled!=raw && lastReported!=epoch.get()){
            lastReported=epoch.get();
            Log.i("HVFA2dp","Pre-AVRCP max="+maxIndex+" limit="+scaled);
        }
        return scaled;
    }
    public static void changed(Intent i){
        if(i.hasExtra("volume_fine_high_warning") || i.hasExtra("volume_fine_enabled"))reset("settings");
    }
    static void reset(String reason){
        epoch.incrementAndGet();
        Log.i("HVFWarning","Reset: "+reason);
    }
    public static void start(Context c){
        try{
            Handler h=new Handler(Looper.getMainLooper());
            h.postDelayed(()->watch(c,0),3000);
        }catch(Throwable e){ Log.w(TAG,"Cannot schedule audio monitor",e); }
    }
    static void watch(Context c,int retry){
        if(boot==-1)return;
        try{
            AudioManager audio=c.getSystemService(AudioManager.class);
            if(boot==-2 || audio==null)throw new IllegalStateException("waiting for audio service");
            if(boot>30)SpeakerTrim.start(c);
            if(!monitoring){
                IntentFilter filter=new IntentFilter();
                for(String a:new String[]{"android.bluetooth.a2dp.profile.action.ACTIVE_DEVICE_CHANGED",
                    "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED",
                    "android.bluetooth.action.LE_AUDIO_ACTIVE_DEVICE_CHANGED",
                    "android.media.AUDIO_BECOMING_NOISY","android.intent.action.HEADSET_PLUG"})
                    filter.addAction(a);
                BroadcastReceiver route=new BroadcastReceiver(){
                    public void onReceive(Context ctx,Intent i){ reset("audio route"); }
                };
                if(Build.VERSION.SDK_INT>=33)c.registerReceiver(route,filter,Context.RECEIVER_EXPORTED);
                else c.registerReceiver(route,filter);
                monitoring=true;
                audio.registerAudioDeviceCallback(new AudioDeviceCallback(){
                    private void update(AudioDeviceInfo[] devices){
                        for(AudioDeviceInfo dev:devices)if(dev.isSink()){reset("output changed");break;}
                    }
                    public void onAudioDevicesAdded(AudioDeviceInfo[] devices){update(devices);}
                    public void onAudioDevicesRemoved(AudioDeviceInfo[] devices){update(devices);}
                },new Handler(Looper.getMainLooper()));
                Log.i(TAG,"Audio monitor ready");
            }
        }catch(Throwable e){
            if(retry<10)new Handler(Looper.getMainLooper()).postDelayed(()->watch(c,retry+1),1500);
            else if(boot!=-2)Log.w(TAG,"Audio monitor unavailable",e);
        }
    }
    static Method safe,index,activate;
    static Field state;
    public static synchronized boolean compatible(){
        if(compatibility!=null)return verified;
        compatibility="未适配，保留系统曲线";
        if(!"dali".equals(Build.DEVICE))return false;
        try(InputStream f=new FileInputStream("/system_ext/lib64/libaudiopolicycustomextensions.so")){
            MessageDigest md=MessageDigest.getInstance("SHA-256");
            byte[] buf=new byte[16384];
            for(int n;(n=f.read(buf))>0;)md.update(buf,0,n);
            StringBuilder hash=new StringBuilder();
            for(byte b:md.digest())hash.append(String.format(Locale.ROOT,"%02x",b&255));
            verified=hash.toString().equals("6bcc9cbcc3839e1537c5d42ff904b3c9e6f9734a9c0974241308e7c8f184df3b")
                && Build.VERSION.SDK_INT==37;
            if(verified)compatibility="原厂音频库匹配";
        }catch(Exception e){
            compatibility="音频库不可读，保留系统曲线";
            Log.w(TAG,compatibility,e);
        }
        Log.i(TAG,compatibility);
        return verified;
    }
    static Method method(Class<?> c,String name,Class<?>... args)throws Exception{
        Method m=c.getDeclaredMethod(name,args);m.setAccessible(true);return m;
    }
    // Called inside SoundDoseHelper's existing safety lock. Leave CSD to Android.
    public static Boolean decide(Object helper,Integer requested,Integer device,Boolean stock,int mode){
        int gen=epoch.get();
        if(gen!=seenEpoch || device!=acknowledgedDevice){acknowledgedDevice=0;seenEpoch=gen;}
        if(mode<0 || !enabled()){acknowledgedDevice=0;return stock;}
        if(mode==0){acknowledgedDevice=0;return verified?Boolean.FALSE:stock;}
        if(!verified || failed)return stock;
        try{
            if(state==null){
                Class<?> c=helper.getClass();
                safe=method(c,"safeDevicesContains",int.class);
                index=method(c,"safeMediaVolumeIndex",int.class);
                activate=method(c,"setSafeMediaVolumeEnabled",boolean.class,String.class);
                Field f=c.getDeclaredField("mSafeMediaVolumeState");f.setAccessible(true);state=f;
            }
            if(!(boolean)safe.invoke(helper,device))return stock;
            int limit=(int)index.invoke(helper,device);
            if(limit<=0)return stock;
            if(requested<=limit){acknowledgedDevice=0;return stock;}
            if(stock){acknowledgedDevice=device;return true;}
            if(state.getInt(helper)!=2 || acknowledgedDevice==device)return stock;
            acknowledgedDevice=device;
            activate.invoke(helper,true,"android");
            boolean active=state.getInt(helper)==3;
            Log.i("HVFWarning","rearmed="+active+" limit="+limit+" device="+device);
            return active || stock;
        }catch(Throwable t){failed=true;Log.w("HVFWarning","Using system policy",t);return stock;}
    }
    public static boolean reply(BroadcastReceiver r,Intent i,int steps){
        if(!QUERY.equals(i.getAction()))return false;
        if(!r.isOrderedBroadcast())return true;
        String trim=steps<=30?"未启用":SpeakerTrim.live==null?"未启动":
            SpeakerTrim.live.reported?"部分播放器补偿失败":SpeakerTrim.live.audio==null?"等待外放":"已就绪";
        String msg="模块在线 · 2.12.7  |  "+(compatibility==null?"未加载细分曲线":compatibility)
            +"\n外放补偿"+trim+"  ·  "+(warning&&!failed&&verified?"耳机提醒已适配":"提醒由系统管理");
        if(boot==-1)msg="模块在线 · 2.12.7  |  已停用，使用系统音量控制";
        r.setResult(-1,msg,null);
        if(!msg.equals(lastStatus)){lastStatus=msg;Log.i(TAG,msg);}
        return true;
    }
}
