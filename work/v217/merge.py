import re,sys,zipfile
from pathlib import Path
root=Path(sys.argv[1])
apk,=list((root/'build/outputs/apk/release').glob('*-unsigned.apk'))
with zipfile.ZipFile(apk) as ui,zipfile.ZipFile(root/'module.apk') as core,zipfile.ZipFile(root/'merged.apk','w') as out:
    for name in ['classes.dex','META-INF/xposed/java_init.list','META-INF/xposed/scope.list','META-INF/xposed/module.prop']:
        out.writestr(name,core.read(name),zipfile.ZIP_DEFLATED)
    for item in ui.infolist():
        n=item.filename
        if n.startswith('assets/dexopt/'):continue
        if re.fullmatch(r'classes\d*\.dex',n):
            n='classes'+str(int(n[7:-4] or 1)+1)+'.dex'
        out.writestr(n,ui.read(item),zipfile.ZIP_DEFLATED if n.endswith('.dex') else item.compress_type)
