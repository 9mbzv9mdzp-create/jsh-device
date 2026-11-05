using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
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
using Wpf.Ui;
using Wpf.Ui.Controls;
using MessageBox = System.Windows.MessageBox;
using static JSH.Device.GlobalPara;
using JSH.Device.View;
using JSH.Device.Tools;
using System.IO;
using System.Reflection;
using DataBase.DAL;
using Utility.Event;
using DataBase.Entity;
using Utility.Extensions;

namespace JSH.Device
{
    /// <summary>
    /// MainWindow.xaml 的交互逻辑
    /// </summary>
    public partial class MainWindow : INotifyPropertyChanged, IWindow
    {
        /// <summary>
        /// MainWindow单例
        /// </summary>
        public static MainWindow Instance => instance;
        private ISnackbarService snackbarService1;
        private INavigationService navigationService1;
        private string userName = "XXX";
        private bool _isUserClosedPane;
        private bool _isPaneOpenedOrClosedFromCode;
        private bool internalIsLogin;
        private DiskInfo diskInfo;
        private string role;
        private string cardNum;
        public static int Jurisdiction { get; set; }
        public string UserName
        {
            get => userName;
            set
            {

                userName = value;
                OnPropertyChanged();
            }
        }
        public string Role { get => role; set { role = value; OnPropertyChanged(); } }
        public string CardNum { get => cardNum; set { cardNum = value; OnPropertyChanged(); } }
        public DiskInfo DiskInfo
        {
            get => diskInfo; set
            {
                diskInfo = value;
                OnPropertyChanged();
            }
        }
        public string GenerateTime { get; set; }
        public string VersionNo { get; set; }
        public bool GenerateTimeChanged { get => generateTimeChanged; set { generateTimeChanged = value; OnPropertyChanged(); } }
        public MainWindow()
        {
            InitializeComponent();
            ProgramInfo();

        }

        public MainWindow(ISnackbarService snackbarService,
        INavigationService navigationService
        )
        {
            InitializeComponent();
            ProgramInfo();
            MenuShow();
            snackbarService.SetSnackbarPresenter(SnackbarPresenter);
            navigationService.SetNavigationControl(Nv);
            var first = Nv.MenuItems.OfType<NavigationViewItem>().Where(a => a.TargetPageTag != "1" && a.Visibility == Visibility.Visible).FirstOrDefault();
            //var first = Config.MenuList.Split(',')[1];
            if (first != null)
            {
                GlobalPara.CachePageTag = first.TargetPageTag;
                //GlobalPara.CachePageTag = first;
            }
            navigationService1 = navigationService;
            snackbarService1 = snackbarService;

            Loaded += (s, e) =>
            {
                WindowStyle = WindowStyle.None;
                WindowState = WindowState.Maximized;
                MouseMove += MainWindow_MouseMove;
                DataContext = this;
                NavigateView += Navigate;
                NavigateViewPara += Navigate;
                OnLogin += OnLoginEvent;
                ShowSnackbar += ShowSnackbarEvent;
                NagigateBack += () =>
                {
                    Nv.GoBack();
                };
                var timeTick = new DispatcherTimer()
                {
                    Interval = TimeSpan.FromSeconds(1),
                };
                timeTick.Tick += (ts, te) =>
                {
                    Time = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}";
                    DiskInfo = DiskProvider.GetDatabaseUsage();
                    if (IsLogin && (DateTime.Now - LastMotionTime).TotalMinutes > GlobalPara.Config.OperationTimeout)
                    {
                        ShowSnackbarEvent("超时", "长时间未登录，自动注销", true);
                        OnLogin?.Invoke(IsLogin = false);
                    }
                };
                //当启动的时候，找到数据库单例的引用。 
                if (!BaseDA.TestConnected().IsSuccess)
                {
                    MessageBox.Show("数据库连接失败，请重新配置数据库连接！");
                    LocalDbSetWindow localDb = new LocalDbSetWindow();
                    var result = localDb.ShowDialog() ?? false;
                    if (!result)
                    {
                        MessageBox.Show("数据库连接配置错误，自动关闭程序！");
                        Application.Current.Shutdown();
                    }
                }
                timeTick.Start();
                TitleBar.Title = GlobalPara.Config.SystemName;
            };
            Closing += (s, e) =>
            {
                var home = App.Resolve<HomeView>();
                if (home == null)
                {
                    return;
                }
                if (home.ConfirmToClose)
                {
                    return;
                }
                if (Nv.SelectedItem.TargetPageType == typeof(HomeView)
                || MessageBox.Show(
                    "请登录后关闭，点击确认跳转到登录页面！"
                    , "确认"
                    , System.Windows.MessageBoxButton.OKCancel
                    , MessageBoxImage.Warning) == System.Windows.MessageBoxResult.OK)
                {
                    GlobalPara.ShowSnackbar("提示", $"登录后关闭程序！", true);
                    home.IsLoginClose = true;
                    Nv.Navigate(typeof(HomeView));
                }
                e.Cancel = true;
            };
            instance = this;
        }

        public void ProgramInfo()
        {
            DiskInfo = new DiskInfo()
            {
                TotalSpace = "893.6GB",
                UsedSpace = "25.4GB",
                AvailableSpace = "868.5GB",
                DatabaseUsage = "0.7GB",
            };
            GenerateTime = File.GetLastWriteTime(Assembly.GetExecutingAssembly().Location).ToString("yyyyMMdd-HHmmss");
            VersionNo = Assembly.GetExecutingAssembly().GetName().Version.ToString();
            //需要校准提示时放开 下面代码
            //GenerateTimeChanged = GenerateTime != GlobalPara.Config.CacheGenerateTime;
        }
        private void MenuShow()
        {
            var menulist = Config.MenuList.Split(',');
            var menuItems = Nv.MenuItems;
            foreach (NavigationViewItem item in menuItems)
            {
                if (menulist.Contains(item.TargetPageTag.ToString()))
                {
                    item.Visibility = Visibility.Visible;
                }
                else
                    item.Visibility = Visibility.Collapsed;
            }
        }
        private void MainWindow_MouseMove(object sender, MouseEventArgs e)
        {
            LastMotionTime = DateTime.Now;
        }

        public event PropertyChangedEventHandler PropertyChanged;
        protected void OnPropertyChanged([CallerMemberName] string propertyName = null)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }
        private string time = "2999-12-12 21:21:59";
        private static MainWindow instance;
        private bool generateTimeChanged;

        public string Time
        {
            get => time;
            set
            {

                time = value;
                OnPropertyChanged();
            }
        }

        public bool InternalIsLogin { get => internalIsLogin; set { internalIsLogin = value; OnPropertyChanged(); } }



        private void MainWindow_OnSizeChanged(object sender, SizeChangedEventArgs e)
        {
            if (_isUserClosedPane)
            {
                return;
            }

            _isPaneOpenedOrClosedFromCode = true;
            Nv.SetCurrentValue(NavigationView.IsPaneOpenProperty, e.NewSize.Width > 1200);
            _isPaneOpenedOrClosedFromCode = false;
        }

        private void NavigationView_OnPaneOpened(NavigationView sender, RoutedEventArgs args)
        {
            if (_isPaneOpenedOrClosedFromCode)
            {
                return;
            }

            _isUserClosedPane = false;
        }

        private void NavigationView_OnPaneClosed(NavigationView sender, RoutedEventArgs args)
        {
            if (_isPaneOpenedOrClosedFromCode)
            {
                return;
            }

            _isUserClosedPane = true;
        }

        private void ShowSnackbarEvent(string title, string msg, bool save)
        {
            snackbarService1.Show(title, msg, ControlAppearance.Dark,
                   new SymbolIcon(SymbolRegular.Warning24),
                  TimeSpan.FromSeconds(1.5d));
            if (save)
            {
                string userInfo = string.Empty;
                if (IsLogin)
                {
                    userInfo = $"[{Role}]:{UserName}_[{cardNum}]-->";
                }
                LogOperation?.Invoke(userInfo + msg);
            }
        }

        private void Navigate(string tag)
        {
            Navigate(tag, null);
        }
        private void Navigate(string tag, object tagData)
        {
            if (string.IsNullOrEmpty(tag))
            {
                tag = "2";
            }
            Nv.NavigateUpdateTag(tag, tagData);
        }
        private void OnLoginEvent(bool isLogin)
        {
            InternalIsLogin = isLogin;
        }

        private void Nv_SelectionChanged(NavigationView sender, RoutedEventArgs args)
        {
            if (noLogin)
            {
                ShowSnackbarEvent("提示", "无登录查看", false);
                noLogin = false;
                CachePageTag = sender.SelectedItem.TargetPageTag;
            }
            else if (!IsLogin && sender.SelectedItem.TargetPageTag != "1")
            {
                CachePageTag = sender.SelectedItem.TargetPageTag;
                ShowSnackbarEvent("提示", "请先登录", false);
                Nv.Navigate("1");
            }
            Nv.SetCurrentValue(NavigationView.IsPaneOpenProperty, false);
        }

        private void BtnLogout_Click(object sender, RoutedEventArgs e)
        {
            OnLogin?.Invoke(IsLogin = false);
        }
        bool noLogin = false;
        private void BtnMain_Click(object sender, RoutedEventArgs e)
        {
            //这里传入 对应界面的Tag值
            noLogin = true;
            Navigate("5");
        }
    }
}
