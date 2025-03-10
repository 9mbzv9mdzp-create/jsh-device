using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Reflection;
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

        protected override void OnStartup(StartupEventArgs e)
        {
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
            MainWindow.Hide();
            ExcpetionWindow ew = new ExcpetionWindow(info);
            ew.ShowDialog();
            Environment.Exit(0);
        }
    }
}
