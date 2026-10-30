using JSH.Device.View;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Windows;
using System.Threading;
using Wpf.Ui.Abstractions;
using Wpf.Ui.DependencyInjection;
using Wpf.Ui;
using DataBase.DAL;
using DataBase.Core;
using JSH.Device.Controls;
using System.Reflection;
using Communication.Interface;
using Newtonsoft.Json;
using Utility.FileHelper;
using Fleck;
using Utility;
using System.Diagnostics;
using Helper;
using ApiHandle;

namespace JSH.Device
{
    /// <summary>
    /// App.xaml 的交互逻辑
    /// </summary>
    public partial class App : Application
    { 
        public static void WriteDeviceLog(object sender, LogEventArgs e)
            => ((App)Current).LogInstance_Log(sender, e);
        static App()
        {
            // SQLite 库文件不存在被自动创建（含建表）后弹窗提示
            // 注意：回调可能不在 UI 线程，弹窗需切回 UI 线程
            GetDBBase.SqliteDbCreated += (s, e) =>
            {
                var msg = $"未检测到本地数据库文件，已自动创建并初始化表结构：\r\n{e.FilePath}";
                var app = Application.Current;
                if (app != null && !app.Dispatcher.CheckAccess())
                {
                    app.Dispatcher.Invoke(new Action(() => MessageBox.Show(msg, "数据库初始化", MessageBoxButton.OK, MessageBoxImage.Information)));
                }
                else
                {
                    MessageBox.Show(msg, "数据库初始化", MessageBoxButton.OK, MessageBoxImage.Information);
                }
            };
        }

        private static readonly IHost _host = Host.CreateDefaultBuilder()
        .ConfigureAppConfiguration(c =>
        {
            _ = c.SetBasePath(AppContext.BaseDirectory);
        })
        .ConfigureServices(
            (_1, services) =>
            {

                var localDBConfig = GlobalPara.Config.SqliteDBConfig;

                //数据库单例注入
                _ = services.AddSingleton(_ => new BaseDataAccess(localDBConfig));
                _ = services.AddSingleton(_ => new CATLMesDataAccess(localDBConfig));

                // App Host
                _ = services.AddHostedService<ApplicationHostService>();
                _ = services.AddNavigationViewPageProvider();

                _ = services.AddSingleton<IWindow, MainWindow>();
                _ = services.AddSingleton<INavigationService, NavigationService>();
                _ = services.AddSingleton<ISnackbarService, SnackbarService>();
                _ = services.AddSingleton<IContentDialogService, ContentDialogService>();
                _ = services.AddSingleton<WindowsProviderService>();


                //自动注入所有单机
                //services.AddTypesSingleton(typeof(DeviceControl));


                //对直接派生子类进行实例注入
                services.AddTypesTransient(typeof(IAutoInjectTransient));
                //对直接派生子类进行单例注入
                services.AddTypesSingleton(typeof(IAutoInjectInstance)); 


                //注入页面，每次打开都会实例化加载 
                //_ = services.AddTransient<>();


                //_ = services.AddStringLocalizer(b =>
                //{
                //    b.FromResource<Translations>(new("pl-PL"));
                //});
            }
        )
        .Build();
        readonly LogWriter log = new LogWriter();
        private WebSocketServer webSocket;
        private List<IWebSocketConnection> allSockets = new List<IWebSocketConnection>();
        private void OnStartup(object sender, StartupEventArgs e)
        {
            // 尝试创建一个命名互斥锁
            //bool createdNew;
            //Mutex mutex = new Mutex(true, "JSH.Device", out createdNew);

            //if (!createdNew)
            //{
            //    // 如果互斥锁已经存在，说明程序已经在运行
            //    MessageBox.Show("程序已经在运行。","提示");
            //    return;
            //}


            //获取进程名称 如果存在与当前进程名称一样说明程序已经在运行
            var current = Process.GetCurrentProcess();
            var processes = Process.GetProcessesByName(current.ProcessName); 
            var other = processes.Where(p => p.Id != current.Id).ToList(); 
            if (other.Count > 0)
            {
                var result = MessageBox.Show("程序已经在运行。点击是强制关闭正在运行的程序！点击否退出。", "提示", MessageBoxButton.YesNo);
                if (result == MessageBoxResult.No)
                {
                    Application.Current.Shutdown();
                    return;
                }
                else
                {
                    // 关闭所有其它进程实例
                    foreach (var p in other)
                    {
                        try
                        {
                            p.Kill();
                        }
                        catch { /* 可以记录日志 */ }
                    }
                }
            }

            this.DispatcherUnhandledException += App_DispatcherUnhandledException;

            GlobalPara.BaseDA = _host.Services.GetRequiredService<BaseDataAccess>();
            GlobalPara.CATLDA = _host.Services.GetRequiredService<CATLMesDataAccess>();

            _host.Start();

            webSocket = new WebSocketServer(GlobalPara.Config.WebSocketLog);
            webSocket.Start(socket =>
            {
                socket.OnOpen = () => { allSockets.Add(socket); };
                socket.OnClose = () => { allSockets.Remove(socket); };
            });


            //Assembly.GetExecutingAssembly().GetTypes()
            //  .Where(t => t.IsClass && !t.IsAbstract && typeof(DeviceControl).IsAssignableFrom(t))
            //  .Select(type => _host.Services.GetService(type))
            //  .Where(instance => instance != null).Cast<DeviceControl>()
            //  .ToList().ForEach(instance => instance.Log += LogInstance_Log);
            HttpHelper2.Instance.Log += LogInstance_Log;
            GlobalPara.LogOperation += LogOperationEvent;

        }

        private void App_DispatcherUnhandledException(object sender, System.Windows.Threading.DispatcherUnhandledExceptionEventArgs e)
        {
            string path = $"d:/data/device/Excpetion/{DateTime.Now.Year}年/{DateTime.Now.Month}月/{DateTime.Now:yyyyMMdd}.txt";
            string info = e.Exception.GetExceptionString();
            log.Log(path, info);
            MainWindow.Hide();
            ExcpetionWindow ew = new ExcpetionWindow(info);
            ew.ShowDialog();
            Environment.Exit(0);
        }

        private void LogOperationEvent(string msg)
        {
            string path = $"d:/data/device/UserOperation/{DateTime.Now.Year}年/{DateTime.Now.Month}月/{DateTime.Now:yyyyMMdd}.txt";
            log.Log(path, $"{DateTime.Now:yyyy-MM-dd HH:mm:ss:ffff}:{msg}");
        }
        private void LogInstance_Log(object sender, LogEventArgs e)
        {
            //这里记录系统日志到本地  
            foreach (var socket in allSockets.ToList())
            {
                socket.Send(JsonConvert.SerializeObject(e));
            }
            string path = $"d:/data/device/{e.LogName}/{DateTime.Now.Year}年/{DateTime.Now.Month}月/{DateTime.Now:yyyyMMdd}.txt";
            log.Log(path, $"{DateTime.Now:HH:mm:ss:ffff}:[{e.LogName}].[{e.Level}].[{e.ErrorCode}].{e.Message}");
        }

        private void OnExit(object sender, ExitEventArgs e)
        {
            _host.StopAsync().Wait();

            _host.Dispose();
        }

        public static object Resolve(Type type) => _host.Services.GetService(type);

        public static T Resolve<T>() => _host.Services.GetService<T>();
    }

    public static class ServiceCollectionExtensions
    {
        /// <summary>
        /// Adds the services necessary for page navigation within a WPF UI NavigationView.
        /// </summary>
        /// <param name="services">The <see cref="IServiceCollection"/> to add the services to.</param>
        /// <returns>The <see cref="IServiceCollection"/> so that additional calls can be chained.</returns>

        public static IServiceCollection AddNavigationViewPageProvider(this IServiceCollection services)
        {
            _ = services.AddSingleton<
                INavigationViewPageProvider,
                DependencyInjectionNavigationViewPageProvider
            >();

            return services;
        }

        /// <summary>
        /// 自动对指定类型的所有直接派生子类进行单例注入
        /// </summary> 
        public static void AddTypesSingleton(this IServiceCollection services, Type serviceType)
        {
            AddToService(services, serviceType, 1);
        }
        /// <summary>
        /// 自动对指定类型的所有直接派生子类进行实例注入
        /// </summary> 
        public static void AddTypesTransient(this IServiceCollection services, Type serviceType)
        {
            AddToService(services, serviceType, 2);
        }

        private static void AddToService(IServiceCollection services, Type serviceType, int addType)
        {
            var types = Assembly.GetExecutingAssembly().GetTypes()
             .Where(t => t.IsClass && !t.IsAbstract && IsDirectlyDerivedFrom(t, serviceType));
            foreach (var type in types)
            {
                if (addType == 1)
                {
                    services.AddSingleton(type);
                }
                else
                {
                    services.AddTransient(type);
                }
            }
        }

        private static bool IsDirectlyDerivedFrom(Type type, Type baseType)
        {
            // 针对接口类型，直接实现接口的类
            if (baseType.IsInterface)
            {
                var interfaces = type.GetInterfaces();
                return interfaces.Contains(baseType) && (type.BaseType == null || !type.BaseType.GetInterfaces().Contains(baseType));
            }
            else
            {
                return type.BaseType == baseType;
            }
        }
    }

    public class WindowsProviderService
    {
        private readonly IServiceProvider _serviceProvider;

        public WindowsProviderService(IServiceProvider serviceProvider)
        {
            _serviceProvider = serviceProvider;
        }

        public void Show<T>()
            where T : class
        {
            if (!typeof(Window).IsAssignableFrom(typeof(T)))
            {
                throw new InvalidOperationException($"The window class should be derived from {typeof(Window)}.");
            }

            Window windowInstance =
                _serviceProvider.GetService<T>() as Window
                ?? throw new InvalidOperationException("Window is not registered as service.");
            windowInstance.Owner = Application.Current.MainWindow;
            windowInstance.Show();
        }
    }

    public class ApplicationHostService : IHostedService
    {
        private readonly IServiceProvider _serviceProvider;

        public ApplicationHostService(IServiceProvider serviceProvider)
        {
            // If you want, you can do something with these services at the beginning of loading the application.
            _serviceProvider = serviceProvider;
        }

        /// <summary>
        /// Triggered when the application host is ready to start the service.
        /// </summary>
        /// <param name="cancellationToken">Indicates that the start process has been aborted.</param>
        public Task StartAsync(CancellationToken cancellationToken)
        {
            return HandleActivationAsync();
        }

        /// <summary>
        /// Triggered when the application host is performing a graceful shutdown.
        /// </summary>
        /// <param name="cancellationToken">Indicates that the shutdown process should no longer be graceful.</param>
        public Task StopAsync(CancellationToken cancellationToken)
        {
            return Task.CompletedTask;
        }

        /// <summary>
        /// Creates main window during activation.
        /// </summary>
        private Task HandleActivationAsync()
        {
            if (Application.Current.Windows.OfType<MainWindow>().Any())
            {
                return Task.CompletedTask;
            }

            IWindow mainWindow = _serviceProvider.GetRequiredService<IWindow>();
            mainWindow.Loaded += OnMainWindowLoaded;
            mainWindow?.Show();

            return Task.CompletedTask;
        }

        private void OnMainWindowLoaded(object sender, RoutedEventArgs e)
        {
            if (!(sender is MainWindow mainWindow))
            {
                return;
            }
            //启动初始界面
            _ = mainWindow.Nv.Navigate(typeof(HomeView));
        }
    }
    public interface IWindow
    {
        event RoutedEventHandler Loaded;

        void Show();
    }
}
