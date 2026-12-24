param([Parameter(Mandatory=$true)][string]$GameDir)
$ErrorActionPreference='Stop'
$root=(Resolve-Path -LiteralPath $GameDir).Path
Add-Type -AssemblyName System.IO.Compression.FileSystem
$out=New-Item -Type Directory -Force -Path "$PSScriptRoot\dist"
$names='HEROES4WOWNOCD.EXE','binkw32.dll','drvmgt.dll','HA312W32.DLL','Mss32.dll','Mp3dec.asi'
$names+=('binkw32.dll','current.aop','default.aop','default.pbg','heroes4.h4r','movies.h4r','Mp3dec.asi','Mss32.dll','music.h4r','storm_override.h4r','storm.aop','STORM.H4R','text.h4r','updates.h4r','winds.aop','x2_override.h4r','x2.h4r','x2t.h4r' | ForEach-Object {"Data/$_"})
$maps=Get-ChildItem -LiteralPath "$root\maps" -Recurse -File -Filter *.h4c
if(!$maps){throw 'Missing maps'}
$names+=($maps | ForEach-Object {$_.FullName.Substring($root.Length+1).Replace('\','/')})
$archive="$out\$([guid]::NewGuid()).zip"
$zip=[IO.Compression.ZipFile]::Open($archive,'Create')
try {
 foreach($name in $names){
  [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,"$root\$name",$name,'Fastest')
 }
} finally {$zip.Dispose()}
$exe="$out\Heroes4-CN.exe"
& "$env:windir\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /r:System.IO.Compression.dll /r:System.IO.Compression.FileSystem.dll /r:System.Windows.Forms.dll "/win32icon:$root\H4WW.ico" "/resource:$archive,Game.zip" "/out:$exe" "$PSScriptRoot\Launcher.cs"
if($LASTEXITCODE){throw 'Compilation failed'}
Get-FileHash $exe
