param([switch]$Offline)
$ErrorActionPreference="Stop"
Set-Location (Resolve-Path "$PSScriptRoot/../..")
if(!$env:JAVA_HOME){$env:JAVA_HOME='C:/Program Files/Android/Android Studio/jbr'}
if(!$env:ANDROID_HOME){$env:ANDROID_HOME="$env:LOCALAPPDATA/Android/Sdk"}
$gd=$env:GRADLE_BIN
if(!$gd){$gd=(Get-Command gradle -ErrorAction Stop).Source}
$tool=$env:APKTOOL_JAR
if(!$tool -or !(Test-Path -LiteralPath $tool)){throw "Set APKTOOL_JAR to Apktool 2.12.1"}
$t=New-Item -ItemType Directory "$env:TEMP/hvf-ui-$([guid]::NewGuid())"
$b="$env:ANDROID_HOME/build-tools/36.0.0"
New-Item -ItemType Directory -Force outputs |Out-Null
$out="outputs/HVF-K80-Lite-2.12.7-Miuix-unsigned.apk"
$j="$env:JAVA_HOME/bin"
$lib="$env:ANDROID_HOME/platforms/android-36/android.jar"
Copy-Item work/v217/* $t -Recurse -Force
$options=@()
if($Offline){$options+="--offline"}
& $gd -p $t.FullName @options :assembleRelease
if($LASTEXITCODE){throw "gradle"}
$stage=New-Item -ItemType Directory "$env:TEMP/hvf217-$([guid]::NewGuid())"
$ui=$t
$t=$stage
Copy-Item work/lite "$t/lite" -Recurse
python work/v217/module/patch.py "$t/lite"
if($LASTEXITCODE){throw "patch"}
& "$j/javac" -encoding UTF-8 --release 11 -cp $lib -d "$t/classes" work/v217/module/Health.java work/v217/module/SpeakerTrim.java
if($LASTEXITCODE){throw "compile"}
& "$j/jar" cf "$t/add.jar" -C "$t/classes" .
& "$b/d8.bat" --lib $lib --min-api 28 --output "$t/add.zip" "$t/add.jar"
if($LASTEXITCODE){throw "dex"}
& "$j/java" -jar $tool d -r -f "$t/add.zip" -o "$t/add"
if($LASTEXITCODE){throw "decode"}
$sub="smali/io/github/usama6878786/hypervolumefine"
Copy-Item "$t/add/$sub/*.smali" "$t/lite/$sub" -Force
& "$j/java" -jar $tool b -f "$t/lite" -o "$t/module.apk"
if($LASTEXITCODE){throw "assemble"}
Copy-Item "$stage/module.apk" "$ui/module.apk" -Force
$t=$ui
python work/v217/merge.py $t merge
if($LASTEXITCODE){throw "merge"}
& "$b/zipalign" -f -P 16 4 "$t/merged.apk" "$t/aligned.apk"
if($LASTEXITCODE){throw "align"}
Copy-Item "$t/aligned.apk" $out -Force
& "$b/zipalign" -c -P 16 4 $out
if($LASTEXITCODE){throw "align verify"}
& "$b/aapt" dump badging $out |Select-Object -First 3
Write-Output "Unsigned output $out"
