using HandyControl.Controls;
using HandyControl.Data;
using HandyControl.Tools.Extension;
using JSH.FireAlarm.ViewModel;
using Microsoft.Win32;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using System.Windows.Threading;
using Utility.FileHelper;
using static HandyControl.Tools.Interop.InteropValues;
using MessageBox = HandyControl.Controls.MessageBox;
using Path = System.IO.Path;
using Window = System.Windows.Window;

namespace JSH.FireAlarm
{
    /// <summary>
    /// MainWindow.xaml 的交互逻辑
    /// </summary>
    public partial class MainWindow : Window
    {
        private static readonly string stopLockFlagPath = Path.Combine(
Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location),
"stoplock");


        private static readonly string lockFlagPath = Path.Combine(
Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location),
"jshProgramLock.lock");

        private bool isButtonClose = false;
        private bool isDebug = false;
        //private HashSet<string> hsHaveGrowl = new HashSet<string>();
        private DispatcherTimer _timer;
        private DispatcherTimer timeToLoadAlarm;
        private string userInfo;
        /// <summary>
        /// 是否人工介入
        /// </summary>
        public bool mansualInvo = false;
        private DateTime cacheInvoTime = DateTime.Now;
        private bool toggleAlarmColor;
        private LogWriter log = new LogWriter();
        public MainWindow()
        {
            InitializeComponent();
            Init();
        }

        private void Init()
        {
        
            DispatcherTimer timer = new DispatcherTimer
            {
                Interval = new TimeSpan(0, 0, 1)
            };
            timer.Tick += (s, e) =>
            {
                txtTime.Text = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
              
            };
            timer.Start();
            this.MouseLeftButtonDown += (s, e) =>
            {
                DragMove();
            };
            btnFullScreen.MouseDoubleClick += BtnFullScreen_Click;
            btn_OpenConfig.Click += Btn_OpenConfig_Click;
            btnClose.Click += BtnClose_Click;
            this.Closing += MainWindow_Closing;
            Loaded += MainWindow_Loaded;

            timeToLoadAlarm = new DispatcherTimer
            {
                Interval = new TimeSpan(0, 0, 1)
            };
            timeToLoadAlarm.Tick += (s, e) =>
            {
                LoadWcsEquipment();
            };
            timeToLoadAlarm.Start();
            DispatcherTimer timer3 = new DispatcherTimer
            {
                Interval = new TimeSpan(0, 0, 1)
            };
            timer3.Tick += (s, e) =>
            { 
                if (GlobalPara.StroageAlarmSL.Count > 0 )
                {
                 
                    if (!mansualInvo)
                    {
                        CBShowTOp.IsChecked = true;
                        Show();
                        WindowState = WindowState.Maximized;
                    }
                    #region 弹窗注释
                    /*  弹窗会出现一个 TargetInvocationException 错误，handycontrol的问题，暂时不用全局信息提示*/

                    //foreach (var alarmInfo in GlobalPara.StroageAlarmSL)
                    //{
                    //    var split = alarmInfo.Split('.');
                    //    var eid = split[0];
                    //    var ename = split[1];
                    //    var sl = split[2];
                    //    var st = split[3];

                    //    if (hsHaveGrowl.Contains(alarmInfo))
                    //        continue;
                    //    var cache = new GrowlInfo()
                    //    {
                    //        Message = $"{eid},{ename}火警 [库位：{sl} 托盘条码：{st}]",
                    //        Token = alarmInfo,
                    //    };
                    //    cache.ActionBeforeClose += (result) =>
                    //    {
                    //        if (!GlobalPara.StroageAlarmSL.Contains(cache.Token) || mansualInvo)
                    //        {
                    //            hsHaveGrowl.Remove(alarmInfo);
                    //            return true;
                    //        } 
                    //        return false;
                    //    };
                    //    if (!mansualInvo)
                    //    {
                    //        try
                    //        {
                    //            Growl.ErrorGlobal(cache);
                    //        }
                    //        catch (Exception)
                    //        { 
                    //        }

                    //        hsHaveGrowl.Add(alarmInfo);
                    //    } 
                    //}
                    #endregion

                    GridMain.Background = toggleAlarmColor ? new SolidColorBrush(Color.FromArgb(0xB2, 0xFF, 0x00, 0x00)) : Brushes.Transparent;
                    ImageFire.Visibility = toggleAlarmColor ? Visibility.Visible: Visibility.Collapsed;
                    toggleAlarmColor ^= true;
                }
                else
                {
                    ImageFire.Visibility= Visibility.Collapsed;

                    CBShowTOp.IsChecked = false;
                    GridMain.Background = Brushes.Transparent;
                }

                if((DateTime.Now - cacheInvoTime).TotalMinutes >= GlobalPara.Config.MansualInvoResetTime)
                {
                    mansualInvo = false;
                    CBShowTOp.IsEnabled = false;
                    BtnLogin.Content = "登录";
                }
            };
            timer3.Start();
        }

      

        private void ChangedAutoStart()
        {
            using (RegistryKey key = Registry.CurrentUser.OpenSubKey("Software\\Microsoft\\Windows\\CurrentVersion\\Run", true))
            { 
                string productName = Assembly.GetExecutingAssembly().GetName().Name; 
                if (GlobalPara.Config.EnableStratUp)
                { 
                    if (key.GetValue(productName) == null)
                    {
                        string appPath = Assembly.GetEntryAssembly().Location; 
                        key.SetValue(productName, appPath);
                    }
                }
                else
                { 
                    if (key.GetValue(productName) != null)
                    {
                        key.DeleteValue(productName, false);
                    }
                }
            }

        }
        private void CloseAsk()
        {
            var result = MessageBox.Show("请确认是否关闭", "询问", MessageBoxButton.YesNo, MessageBoxImage.Question);
            if (result == MessageBoxResult.Yes)
            {
                isButtonClose = true;
                Close();
                Application.Current.Shutdown();
            }
        }
        public void LoadWcsEquipment()
        {
            var equips = GlobalPara.WCSApi.GetEquipments();
            if(!equips.IsSuccess)
            {
                return;
            }
            if (DataContext is MainWindowViewModel mwm)
            {
                if (mwm.EquipmentStatuses == null)
                {
                    mwm.EquipmentStatuses = new System.Collections.ObjectModel.ObservableCollection<Models.EquipmentStatusModel>();
                }
                foreach (var equip in equips.Result)
                {
                    if (!equip.EquipmentType.ToUpper().Contains("RGV"))
                        continue; 
                    var alarm = GlobalPara.WMSApi.GetSmokeAlarmSL(new Tools.RequestBase()
                    {
                        EID = equip.EquipmentId,
                        UniqueCoding = equip.UniqueCoding,
                    });

                    var item = mwm.EquipmentStatuses.Where(a => a.EquipmentId == equip.EquipmentId).FirstOrDefault();
                    if (!alarm.Success || alarm.data.Count == 0)
                    {
                        if (item != null)
                        {
                            item.EquipmentStatus = new System.Collections.ObjectModel.ObservableCollection<Tools.FireAlarmData>();
                            mwm.EquipmentStatuses.Remove(item);
                        }
                        continue; 
                    }
                    var alarmData = new Models.EquipmentStatusModel()
                    {
                        EquipmentId = equip.EquipmentId,
                        EquipmentName = equip.EquipmentName,
                        EquipmentStatus = new System.Collections.ObjectModel.ObservableCollection<Tools.FireAlarmData>(alarm.data)
                    };
                    if (item != null)
                    {
                        item.EquipmentStatus = new System.Collections.ObjectModel.ObservableCollection<Tools.FireAlarmData>(alarm.data);
                    }
                    else
                    {

                        mwm.EquipmentStatuses.Add(alarmData);
                    } 
                    var esm = mwm.EquipmentStatuses.Where(a => a.EquipmentId == equip.EquipmentId).FirstOrDefault(); 
                    esm.ShowMsg($"查询火警{alarm.code}.{alarm.msg}");
                  
                }
            }
         
        }
        private void ShowMsg(string msg)
        {
            var path = Directory.GetCurrentDirectory() + $"/Operationlog/{DateTime.Now.Year}年/{DateTime.Now.Month}月/{DateTime.Now:yyyyMMdd}.txt";
            log.Log(path,$"{DateTime.Now}:{msg}");
        }
        private void HideInfo()
        {
           
            //NotifyIcon.ShowBalloonTip("火警监控报警系统",  "隐藏到最小化！", NotifyIconInfoType.None, "NotifyIconDemo");
            //Growl.Info(new GrowlInfo()
            //{
            //    Message = "隐藏到最小化！",

            //    WaitTime = 2,
            //});
        }
        private void StartProcessWatcher()
        {
            
            // 启动时立即启动ProgramLock
            StartProgramLock();

            // 定时检查ProgramLock进程
            _timer = new DispatcherTimer();
            _timer.Interval = TimeSpan.FromSeconds(2);  // 每2秒检查一次
            _timer.Tick += CheckAndRestartProgramLock;
            _timer.Start();
        }

        private void StartProgramLock()
        {
            try
            {
                string currentDir = Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location);
                string programLockPath = Path.Combine(currentDir, "ProgramLock.exe"); 
                if (File.Exists(programLockPath))
                {
                    if (IsAppAlreadyRunning())
                    {
                        return;
                    }
                    var startInfo = new ProcessStartInfo
                    {
                        FileName = programLockPath,
                        WindowStyle = ProcessWindowStyle.Hidden
                    };
                    Process.Start(startInfo);
                    
               
                }
                else
                {
                    MessageBox.Show("ProgramLock.exe未找到！");
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"启动ProgramLock失败: {ex.Message}");
            }
        }
        private bool IsAppAlreadyRunning()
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
        private void CheckAndRestartProgramLock(object sender, EventArgs e)
        {
            StartProgramLock(); 
        }

        protected override void OnClosed(EventArgs e)
        {
            _timer?.Stop();
            base.OnClosed(e);
        }
        #region 控件事件 
        private void MainWindow_Loaded(object sender, RoutedEventArgs e)
        {
#if DEBUG
            isDebug = true;
#endif
            
            Task.Run(async () =>
            {
                await Task.Delay(500);
                App.Current.Dispatcher.Invoke(() => 
                BtnClose_Click(sender, e));
            });
            BtnLogin.Content = "登录";
            StartProcessWatcher();
            if (isDebug)
                return; 

            ChangedAutoStart();
        }
        private void CBShowTOp_Checked(object sender, RoutedEventArgs e)
        {
            Topmost = true;
            ShowMsg($"{(string.IsNullOrWhiteSpace(userInfo) ? "系统": userInfo)}->顶端显示->开!");
        }
        private void CBShowTOp_Unchecked(object sender, RoutedEventArgs e)
        {
            Topmost = false;
            ShowMsg($"{(string.IsNullOrWhiteSpace(userInfo) ? "系统" : userInfo)}->顶端显示->关!");

        }

        private void CBMansualInvo_Unchecked(object sender, RoutedEventArgs e)
        {
            mansualInvo = false;
        }
        private void BtnLogin_Click(object sender, RoutedEventArgs e)
        {
            if (!(sender is Button btn)) return;
            if(btn.Content == "登录")
            {
                LoginWindow login = new LoginWindow();
                this.Topmost = false;
                login.Topmost = true;
               login.ShowDialog()  ;
                var result = login.IsLogin;
                Topmost = true;
                if (result)
                {
                    mansualInvo = true;
                    userInfo = (string.IsNullOrWhiteSpace(login.UserCard) ? $"[{login.UserName}]" : $"[{login.UserCard}]");
                    ShowMsg($"{userInfo}登录成功!");
                    cacheInvoTime = DateTime.Now;
                    btn.Content = "注销";
                    CBShowTOp.IsEnabled = true;
                    Growl.Success(new GrowlInfo()
                    {
                        Message = $"[{userInfo}]登录成功，{GlobalPara.Config.MansualInvoResetTime}分钟后自动注销",
                        WaitTime = 2,
                    });
                }
            }
            else
            {
                mansualInvo = false;
                userInfo = string.Empty;
                CBShowTOp.IsEnabled = false;
                btn.Content = "登录";
            }
           
        }
        private void BtnTest_Click(object sender, RoutedEventArgs e)
        { 
            Growl.Warning(new GrowlInfo()
            {
                Message = "无法隐藏，当前有火警！请登录取消顶端显示！",
                Type = InfoType.Warning,
                 
                WaitTime = 2,
            });
        }
        private void MainWindow_Closing(object sender, System.ComponentModel.CancelEventArgs e)
        {
            if (!isButtonClose)
            { 
                e.Cancel = true; 
            } 
        }
      
        private void BtnClose_Click(object sender, RoutedEventArgs e)
        {
            if (GlobalPara.StroageAlarmSL.Count > 0 && !mansualInvo)
            {
                Growl.Warning(new GrowlInfo()
                {
                    Message = "无法隐藏，当前有火警！请登录取消顶端显示！",  
                    WaitTime = 2,
                });
                //MessageBox.Info("无法隐藏，当前有火警！，请登录取消顶端显示！");
                return;
            }
            Hide();
            HideInfo();
        }

        private void Btn_OpenConfig_Click(object sender, RoutedEventArgs e)
        {
            if (GlobalPara.StroageAlarmSL.Count > 0)
            {
                Growl.Info(new GrowlInfo()
                {
                    Message ="当前正在报警，无法进入设置界面！",
                    WaitTime = 2,
                });
                return;
            }
            this.Hide();
            timeToLoadAlarm.Stop();
            ConfigWindow cw = new ConfigWindow();
            cw.ShowDialog();
            this.Show();
            timeToLoadAlarm.Start();

        }

        private void BtnFullScreen_Click(object sender, RoutedEventArgs e)
        {
            var btn = sender as Button;
            if (btn != null)
            {
                if (btn.Tag.ToString() == "全屏")
                {
                    this.WindowState = WindowState.Maximized;

                    btn.Tag = "复原";

                    if (btn.Content is StackPanel sp)
                    {
                        sp.Children[0].Visibility = Visibility.Collapsed;
                        sp.Children[1].Visibility = Visibility.Visible;
                    }
                }
                else if (btn.Tag.ToString() == "复原")
                {
                    this.WindowState = WindowState.Normal;
                    btn.Tag = "全屏";
                    if (btn.Content is StackPanel sp)
                    {
                        sp.Children[0].Visibility = Visibility.Visible;
                        sp.Children[1].Visibility = Visibility.Collapsed;
                    }
                }
            }
        }
  

        private void MenuItem_Click(object sender, RoutedEventArgs e)
        {
            CloseAsk();

        }

        private void MenuItemShow_Click(object sender, RoutedEventArgs e)
        {
            Show();
        }

        private void NotifyIconContextContent_MouseDoubleClick(object sender, RoutedEventArgs e)
        {
            if (Visibility == Visibility.Visible)
            {
                Hide();
                HideInfo(); 
            }
            else
            { 
                Show();
                Topmost = true;
                Topmost = false;
            }
        }
    
        private void GridTitle_MouseDown(object sender, MouseButtonEventArgs e)
        {
            if(e.ClickCount == 2)
            {
                if(WindowState == WindowState.Maximized)
                {
                    WindowState = WindowState.Normal;
                }
                else if(WindowState == WindowState.Normal)
                {
                    WindowState = WindowState.Maximized;
                }
            }
        }
        #endregion

     
    }
}
