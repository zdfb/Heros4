using System;
using System.IO;
using System.IO.Compression;
using System.Diagnostics;
using System.Reflection;
using System.Windows.Forms;
class Heroes4 {
 [STAThread] static int Main() {
  try {
   string root=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"Heroes4-CN","1.0");
   if(!Directory.Exists(root)){
    var tmp=root+"-"+Guid.NewGuid().ToString("N");
    using(var s=Assembly.GetExecutingAssembly().GetManifestResourceStream("Game.zip"))
    using(var z=new ZipArchive(s,ZipArchiveMode.Read))
      z.ExtractToDirectory(tmp);
    Directory.CreateDirectory(Path.Combine(tmp,"games"));
    Directory.Move(tmp,root);
   }
   var p=new ProcessStartInfo(Path.Combine(root,"HEROES4WOWNOCD.EXE"));
   p.UseShellExecute=false;
   p.WorkingDirectory=root;
   p.EnvironmentVariables["__COMPAT_LAYER"]="DWM8And16BitMitigation HIGHDPIAWARE";
   Process.Start(p);
   return 0;
  } catch(Exception e){MessageBox.Show(e.Message,"Heroes IV"); return 1;}
 }
}
