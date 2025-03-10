using HandyControl.Controls;
using HandyControl.Data;
using JSH.FireAlarm.ViewModel;
using Microsoft.Win32;
using System;
using System.Collections.Generic;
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
using static HandyControl.Tools.Interop.InteropValues;
using MessageBox = HandyControl.Controls.MessageBox;
using Window = System.Windows.Window;

namespace JSH.FireAlarm
{
    /// <summary>
    /// MainWindow.xaml 的交互逻辑
    /// </summary>
    public partial class MainWindow : Window
    {

        private bool isButtonClose = false;
        private bool isDebug = false;
        //private HashSet<string> hsHaveGrowl = new HashSet<string>();

        /// <summary>
        /// 是否人工介入
        /// </summary>
        private bool mansualInvo = false;
        private DateTime cacheInvoTime = DateTime.Now;
        private bool toggleAlarmColor;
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

            DispatcherTimer timer2 = new DispatcherTimer
            {
                Interval = new TimeSpan(0, 0, 1)
            };
            timer2.Tick += (s, e) =>
            {
                LoadWcsEquipment();
            };
            timer2.Start();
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
                    toggleAlarmColor ^= true;
                }
                else
                {
                    CBShowTOp.IsChecked = false;
                    GridMain.Background = Brushes.Transparent;
                }

                if((DateTime.Now - cacheInvoTime).TotalMinutes >= GlobalPara.Config.MansualInvoResetTime)
                {
                    mansualInvo = false; 
                }
            };
            timer3.Start();
        }

        private void MainWindow_Loaded(object sender, RoutedEventArgs e)
        {
#if DEBUG
            isDebug = true;
#endif
            if (isDebug) 
                return; 
            ChangedAutoStart(); 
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
               

                    if (!alarm.Success) 
                        continue; 
                    var item = mwm.EquipmentStatuses.Where(a => a.EquipmentId == equip.EquipmentId).FirstOrDefault(); 
                    if (item != null)
                    {
                        item.EquipmentStatus = new System.Collections.ObjectModel.ObservableCollection<Tools.FireAlarmData>(
                           /*  报警测试
                            *  test ? new List<Tools.FireAlarmData>()
                             {
                                  new Tools.FireAlarmData()
                                 {
                                      SLCode = "1234",
                                      STCode = "rrrrrr"
                                 } ,  new Tools.FireAlarmData()
                                 {
                                      SLCode = "1234",
                                      STCode = "rrrrrr"
                                 } ,  new Tools.FireAlarmData()
                                 {
                                      SLCode = "1234",
                                      STCode = "rrrrrr"
                                 } ,  new Tools.FireAlarmData()
                                 {
                                      SLCode = "1234",
                                      STCode = "rrrrrr"
                                 } ,
                             } : */
                             
                             alarm.data); 
                    }
                    else
                    {
                        mwm.EquipmentStatuses.Add(new Models.EquipmentStatusModel()
                        {
                            EquipmentId = equip.EquipmentId,
                            EquipmentName = equip.EquipmentName,
                            EquipmentStatus = 
                            /* 报警测试
                            test ? new System.Collections.ObjectModel.ObservableCollection<Tools.FireAlarmData>()
                            {
                                 new Tools.FireAlarmData()
                                 {
                                      SLCode = "1234",
                                      STCode = "rrrrrr"
                                 }
                            } :
                            */
                            new System.Collections.ObjectModel.ObservableCollection<Tools.FireAlarmData>(alarm.data)
                        });
                    }
                 
                   
                    var esm = mwm.EquipmentStatuses.Where(a => a.EquipmentId == equip.EquipmentId).FirstOrDefault(); 
                    esm.ShowMsg($"查询火警{alarm.code}.{alarm.msg}");
                  
                }
            }
         
        }
    
        private void HideInfo()
        {
            if(GlobalPara.StroageAlarmSL.Count > 0 && !mansualInvo)
            {
                Growl.Info(new GrowlInfo()
                {
                    Message = "无法隐藏，当前有火警！",

                    WaitTime = 2,
                });
                MessageBox.Info("无法隐藏，当前有火警！，请勾选人工介入！");
                return;
            }
            //NotifyIcon.ShowBalloonTip("火警监控报警系统",  "隐藏到最小化！", NotifyIconInfoType.None, "NotifyIconDemo");
            //Growl.Info(new GrowlInfo()
            //{
            //    Message = "隐藏到最小化！",

            //    WaitTime = 2,
            //});
        }

        #region 控件事件
      
        private void CBShowTOp_Checked(object sender, RoutedEventArgs e)
        {
            Topmost = true;
        }
        private void CBShowTOp_Unchecked(object sender, RoutedEventArgs e)
        {
            Topmost = false;
        }
        private void CBMansualInvo_Checked(object sender, RoutedEventArgs e)
        {
            var ask = MessageBox.Ask($"人工介入后，将取消顶端显示，请确认操作，{GlobalPara.Config.MansualInvoResetTime}分钟后自动恢复");
            if(ask == MessageBoxResult.OK)
            {
                mansualInvo = true;
                cacheInvoTime = DateTime.Now;
            }
        }
        private void CBMansualInvo_Unchecked(object sender, RoutedEventArgs e)
        {
            mansualInvo = false;
        }
        private void BtnTest_Click(object sender, RoutedEventArgs e)
        { 
            Growl.Info(new GrowlInfo()
            {
                Message = "无法隐藏，当前有火警！",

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
            ConfigWindow cw = new ConfigWindow();
            cw.ShowDialog();
            this.Show();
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
