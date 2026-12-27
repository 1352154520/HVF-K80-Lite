package io.github.usama6878786.hypervolumefine;
import android.content.Context;
import android.media.*;
import android.os.*;
import android.util.Log;
import java.lang.reflect.Method;
import java.util.List;

public final class SpeakerTrim extends AudioManager.AudioPlaybackCallback implements Runnable {
    static volatile int index, count;
    static volatile SpeakerTrim live;
    final Handler handler;
    final Context context;
    volatile AudioManager audio;
    volatile boolean reported;
    final java.util.HashMap<Integer,Float> trimmed=new java.util.HashMap<>();
    final java.util.HashSet<Integer> present=new java.util.HashSet<>();
    Method getId,getState,getProxy,volumeDb,setId,applyShape;
    int lastSize;
    void cache(Class<?> type)throws Exception{
        if(getId!=null)return;
        getState=type.getMethod("getPlayerState");
        getProxy=type.getMethod("getPlayerProxy");
        volumeDb=Class.forName("android.media.AudioSystem").getMethod("getStreamVolumeDB",int.class,int.class,int.class);
        setId=VolumeShaper.Configuration.Builder.class.getMethod("setId",int.class);
        getId=type.getMethod("getPlayerInterfaceId");
    }
    SpeakerTrim(Context c,Handler h){context=c;handler=h;}
    public static synchronized void start(Context c){
        if(live!=null || !Health.enabled() || !Health.compatible())return;
        HandlerThread t=new HandlerThread("HVF-Speaker");t.start();
        live=new SpeakerTrim(c,new Handler(t.getLooper()));
        live.handler.post(live);
    }
    public static void update(int i,int n){
        index=i;count=n;
        SpeakerTrim s=live;
        if(s!=null && (s.audio!=null || n>30)){s.handler.removeCallbacks(s);s.handler.post(s);}
    }
    public void run(){
        if(count<=30)return;
        try {
            if(audio==null){
                AudioManager manager=context.getSystemService(AudioManager.class);
                manager.registerAudioPlaybackCallback(this,handler); audio=manager;Log.i("HVFTrim","Callback ready");
            }
            apply(audio.getActivePlaybackConfigurations());
        }catch(Throwable t){warn(t);}
    }
    void warn(Throwable t){if(!reported){Log.w("HVFTrim","Skipped player trim",t);reported=true;}}
    public void onPlaybackConfigChanged(List<AudioPlaybackConfiguration> list){
        try{apply(list);}catch(Throwable t){warn(t);}
    }
    void apply(List<AudioPlaybackConfiguration> list)throws Exception{
        int n=count, i=index;
        if(n<=30 || list==null || !Health.enabled())return;
        present.clear();
        for(AudioPlaybackConfiguration p:list){ try {
            cache(p.getClass());
            int id=(int)getId.invoke(p);
            present.add(id);
            int u=p.getAudioAttributes().getUsage();
            if(u!=1 && u!=14 && u!=0)continue;
            if((int)getState.invoke(p)!=2)continue;
            AudioDeviceInfo device=p.getAudioDeviceInfo();
            boolean speaker=device!=null && device.getType()==AudioDeviceInfo.TYPE_BUILTIN_SPEAKER;
            float db=0;
            if(speaker && i>0 && i<n){
                int hi=(30*i+n-1)/n;
                float frac=hi-30f*i/n;
                if(frac>0){
                    Method m=volumeDb;
                    float top=(float)m.invoke(null,3,hi,2);
                    float low=hi==1?top-10f:(float)m.invoke(null,3,hi-1,2);
                    if(Float.isFinite(low)&&Float.isFinite(top)&&low<=top)db=Math.max(-12f,(low-top)*frac);
                }
            }
            Float previous=trimmed.get(id);
            if(previous==null?db==0:previous.floatValue()==db)continue;
            Object proxy=getProxy.invoke(p);
            if(proxy==null)continue;
            float gain=(float)Math.pow(10,db/20);
            VolumeShaper.Configuration.Builder b=new VolumeShaper.Configuration.Builder();
            setId.invoke(b,14);
            VolumeShaper.Configuration c=b.setDuration(10).setCurve(new float[]{0,1},new float[]{gain,gain}).build();
            if(applyShape==null)applyShape=proxy.getClass().getMethod("applyVolumeShaper",VolumeShaper.Configuration.class,VolumeShaper.Operation.class);
            applyShape.invoke(proxy,c,VolumeShaper.Operation.PLAY);
            if(db==0)trimmed.remove(id);else trimmed.put(id,db);
            Log.d("HVFTrim","index="+i+" speaker="+speaker+" trimDb="+db);
        }catch(Throwable e){warn(e);} }
        trimmed.keySet().retainAll(present);
        present.clear();
        if(lastSize!=trimmed.size()){
            lastSize=trimmed.size();
            Log.d("HVFTrim","Tracked players="+lastSize);
        }
    }
}
