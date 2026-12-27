from pathlib import Path
import sys
root=Path(sys.argv[1])
ns='io/github/usama6878786/hypervolumefine'
d=root/'smali'/ns
def read(name):return (d/(name+'.smali')).read_text(encoding='utf8')
def write(name,s):(d/(name+'.smali')).write_bytes(s.replace('@NS',ns).encode())
def sub(s,a,b):
 assert s.count(a)==1,a
 return s.replace(a,b)
s=read('CurveGuard')
i=s.index('    const-string v1, "OS4.')
j=s.index('    if-eqz v1,:ret',i)
s=s[:i]+'''    invoke-static {},L@NS/Health;->compatible()Z
    move-result v1
'''+s[j:]

write('CurveGuard',s)
s=read('VolumeFineModule')
s=sub(s,'    .line 202','''    const-string v1, "io.github.usama6878786.hypervolumefine.STATUS_51"
    invoke-virtual {v2,v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
    .line 202''')
s=sub(s,'    const-string v1,"Media warning switch ready"','''    const/4 v1,1
    sput-boolean v1,L@NS/Health;->warning:Z
    const-string v1,"Media warning switch ready"''')
s=s[:s.index('.method final warningEnabled')]+'''
.method final warningMode()I
    .locals 3
    const/4 v1,1
    invoke-static {},L@NS/Health;->enabled()Z
    move-result v2
    if-ne v2,v1,:disabled
    const-string v0,"volume_fine_high_warning"
    invoke-direct {p0,v0,v1},L@NS/VolumeFineModule;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
    :disabled
    const/4 v0,-1
    return v0
.end method
'''
write('VolumeFineModule',s)
s=read('VolumeFineModule$1')
s=sub(s,'    :cond_0\n','''    :cond_0
    sget v1,L@NS/CurveGuard;->logical:I
    invoke-static {p0,p2,v1},L@NS/Health;->reply(Landroid/content/BroadcastReceiver;Landroid/content/Intent;I)Z
    move-result v1
    if-eqz v1,:save_config
    return-void
    :save_config
    .line 210
''')
write('VolumeFineModule$1',s)
s=read('WarningHook').replace('.locals 4','.locals 6')
s=s[:s.index('    sget-object v1,Ljava/lang/Boolean;')]+s[s.index('    const/4 v1,0'):]
i=s.index('    iget-object v1,p0')
j=s.index('    :end\n',i)
s=s[:i]+'''    iget-object v4,p0,L@NS/WarningHook;->f$0:L@NS/VolumeFineModule;
    invoke-virtual {v4},L@NS/VolumeFineModule;->warningMode()I
    move-result v4
    invoke-interface {p1},Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;
    move-result-object v1
    const/4 v2,1
    invoke-interface {p1,v2},Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2,Ljava/lang/Integer;
    const/4 v3,2
    invoke-interface {p1,v3},Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3,Ljava/lang/Integer;
    check-cast v0,Ljava/lang/Boolean;
    invoke-static {v1,v2,v3,v0,v4},L@NS/Health;->decide(Ljava/lang/Object;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;I)Ljava/lang/Boolean;
    move-result-object v0
'''+s[j:]
write('WarningHook',s)
s=read('VolumeFineModule')
s=sub(s,'    invoke-static {v4}, L'+ns+'/CurveGuard;->steps(I)I','''    iget-boolean v8,v3,L@NS/VolumeFineModule$Config;->enabled:Z
    invoke-static {v8,v4,v2},L@NS/Health;->pin(ZILjava/util/Map;)I
    move-result v4
    if-gez v4,:boot_enabled
    const/4 v4,0
    iput-boolean v4,v3,L@NS/VolumeFineModule$Config;->enabled:Z
    goto :boot_done
    :boot_enabled
    const/4 v8,1
    iput-boolean v8,v3,L@NS/VolumeFineModule$Config;->enabled:Z
    :boot_done
    invoke-static {v4}, L@NS/CurveGuard;->steps(I)I''')
s=sub(s,'    .line 620','''    if-lez v4,:no_cap
    move v7,v4
    :no_cap
    .line 620''')
s=sub(s,'    const-string v0, "register config receiver failed: "','''    invoke-static {},L@NS/Health;->ready()Z
    move-result v0
    if-nez v0,:ready
    return-void
    :ready
    const-string v0, "register config receiver failed: "''')
s=sub(s,'/SpeakerTrim;->start(Landroid/content/Context;)V','/Health;->start(Landroid/content/Context;)V')
i=s.index('.method synthetic lambda$hookA2dpSafeVolumeLimit')
j=s.index('    check-cast v0, Ljava/lang/Integer;',i)
s=s[:j]+'''    invoke-static {},L@NS/Health;->enabled()Z
    move-result v1
    if-nez v1,:apply_limit
    return-object v0
    :apply_limit
'''+s[j:]
# Preserve the stock device, CSD and raw-limit checks above this branch.
j=s.index('    invoke-virtual {p3, p1}, Ljava/lang/reflect/Field;->getBoolean',i)
k=s.index('    const/4 p2, 0x3',j)
s=s[:j]+"""    invoke-virtual {p3, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    move-result p3
"""+s[k:]
j=s.index('    div-int/lit8 p1, p1, 0xa',j)
k=s.index('    invoke-static {v1}, Ljava/lang/Integer;->valueOf',j)
s=s[:j]+"""    sget p2,L@NS/CurveGuard;->logical:I
    invoke-static {v1,p1,p2,p3},L@NS/Health;->a2dpLimit(IIIZ)I
    move-result v1
"""+s[k:]
i=s.index('.method private declared-synchronized persist(')
j=s.index('    .line 233',i)
j=s.index('    :cond_0',j)+len('    :cond_0')
s=s[:j]+'''
    invoke-static {p1},L@NS/Health;->changed(Landroid/content/Intent;)V
'''+s[j:]
write('VolumeFineModule',s)
for f in d.glob('*.smali'):
 if f.stem.startswith(('M3Switch','SettingsActivity','Manifest','R$')) or f.stem=='R':f.unlink()
