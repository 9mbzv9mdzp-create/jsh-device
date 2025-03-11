using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Timers;
using Timer = System.Timers.Timer;

namespace ProgramLock
{
    internal class Program
    {
        private static Timer _timer;
        private static Mutex _mutex;
 
        private const string MutexName = "Global\\ProgramLock";
        private static readonly string stopLockFlagPath = Path.Combine(
Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location),
"stoplock");
        private static readonly string lockFlagPath = Path.Combine(
  Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location),
  "jshFireAlarm.lock");

        private static readonly string myLockFlagPath = Path.Combine(
Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location),
"jshProgramLock.lock");
        static void Main()
        {
            bool createdNew;
            _mutex = new Mutex(true, MutexName, out createdNew);

            if (!createdNew)
            {
                return;
            }
            if (!File.Exists(myLockFlagPath))
            {
                File.Create(myLockFlagPath).Close();
            }
            File.Open(myLockFlagPath, FileMode.Open);
         
            
            StartWpfWatcher();
            Console.ReadLine(); // 阻塞主线程保持程序运行
        }

        // 隐藏控制台窗口（仅对控制台项目有效）
        [System.Runtime.InteropServices.DllImport("kernel32.dll")]
        static extern IntPtr GetConsoleWindow();

        [System.Runtime.InteropServices.DllImport("user32.dll")]
        static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);

        const int SW_HIDE = 0;
        static void HideConsoleWindow()
        {
            IntPtr handle = GetConsoleWindow();
            ShowWindow(handle, SW_HIDE);
        }
        private static void StartWpfWatcher()
        {
            // 立即检查一次
            CheckAndRestartWpf();

            // 定时检查
            _timer = new Timer(2000); // 每3秒检查一次
            _timer.Elapsed += (s, e) => CheckAndRestartWpf();
            _timer.AutoReset = true;
            _timer.Start();
        }

        private static void CheckAndRestartWpf()
        {
            try
            { 
                if (IsAppAlreadyRunning())
                {
                    Console.WriteLine("程序已经在运行。", "提示");
                    return;
                }
                string currentDir = Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location);
                string wpfPath = Path.Combine(currentDir, "JSH.FireAlarm.exe");

                if (File.Exists(wpfPath))
                {
                    Process.Start(wpfPath);
                }
                
               
            }
            catch (Exception ex)
            {
                File.WriteAllText("error.log", $"重启失败: {ex.Message}");
            }
        }
        private static  bool IsAppAlreadyRunning()
        {
            try
            {
                if (File.Exists(stopLockFlagPath))
                {
                    return true;
                }
                if (!File.Exists(lockFlagPath))
                {
                    return false;
                }
                File.Delete(lockFlagPath);
                return false; 
            }
            catch (IOException)
            {
                // 如果文件已经存在，表示程序已经在运行
                return true;
            }
        }
    }

    public static class ObjectExtension
    {
        public static T CastTo<T>(this object value)
        {
            if (!typeof(T).IsValueType || value == null)
            {
                if (value is T)
                {
                    return (T)value;
                }

                return default(T);
            }

            return (T)Convert.ChangeType(value, typeof(T));
        }
    }
}
