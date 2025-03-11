using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using Utility;

namespace JSH.FireAlarm
{
    /// <summary>
    /// App.xaml 的交互逻辑
    /// </summary>
    public partial class App : Application
    {
        private static readonly string myLockFlagPath = Path.Combine(
Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location),
"jshFireAlarm.lock");
        private FileStream _lockFileStream; // 全局持有文件流，防止释放
 
        protected override void OnStartup(StartupEventArgs e)
        {
            try
            { 
                _lockFileStream = File.Open(
                    myLockFlagPath,
                    FileMode.OpenOrCreate,
                    FileAccess.ReadWrite,
                    FileShare.None  
                );
                 
                base.OnStartup(e);
            }
            catch (IOException ex)
            { 
                MessageBox.Show("程序已在运行中！");
                Current.Shutdown(); // 关闭当前实例
            }
            this.DispatcherUnhandledException += App_DispatcherUnhandledException;
            base.OnStartup(e);
        }

        private void App_DispatcherUnhandledException(object sender, System.Windows.Threading.DispatcherUnhandledExceptionEventArgs e)
        {
          
            if(e.Exception is TargetInvocationException)
            {
                return;
            }
            string info = e.Exception.GetExceptionString();
            ((MainWindow)MainWindow).mansualInvo = true;
            MainWindow.Hide();
            ExcpetionWindow ew = new ExcpetionWindow(info);
            ew.ShowDialog();
             Unlock();
            Application.Current.Shutdown();
        }

        protected override void OnExit(ExitEventArgs e)
        {
            Unlock();
            base.OnExit(e);
        }

        private void Unlock()
        {
            _lockFileStream?.Dispose();

            // 可选：删除锁文件
            try { File.Delete(myLockFlagPath); }
            catch { /* 忽略删除异常 */ }
        }
    }
}
