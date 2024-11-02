using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.IO;

namespace Utility.FileHelper
{
    public class LogWriter
    { 
        private string path;
        private  readonly object lockObj = new object();
        public LogWriter()
        {

        }
        public LogWriter(string path)
        { 
            this.path = path; 
        }

        public void Log(string message)
        {
            Log(path,message);
        }

        public void Log(string path, string message)
        {
            string directory = Path.GetDirectoryName(path);
            if (!Directory.Exists(directory))
            {
                Directory.CreateDirectory(directory);
            }
            if (!File.Exists(path))
            {
                File.Create(path).Close();
            }
            lock (lockObj)
            {
                using (var writer = new StreamWriter(path, true))
                {
                    writer.WriteLine(message);
                }
               
            }
        }
    }
}
