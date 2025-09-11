using Controls;
using JSH.Device.Controls;
using JSH.Device.View.InternalView;
using Newtonsoft.Json;
using PropertyTools.Wpf;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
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
using static JSH.Device.GlobalPara;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.StartPanel;

namespace JSH.Device.View
{
    /// <summary>
    /// HomeView.xaml 的交互逻辑
    /// </summary>
    public partial class HomeView : UserControl,IAutoInjectInstance
    {
        public bool IsLoginClose = false;
        public bool ConfirmToClose = false;
        public HomeView()
        {
            InitializeComponent();
            var timeTick = new DispatcherTimer()
            {
                Interval = TimeSpan.FromSeconds(3),
            };
            timeTick.Tick += (s, e) =>
            {
                CardNum.Focus();
                if (IsLogin)
                {
                    //timeTick.Stop();
                }
            };
            timeTick.Start();
            Loaded += (s, e)=>
            {
                if (LoginMethodComboBox.SelectedIndex == 1)
                    CardNum.Focus();
            };
            Unloaded += (s, e) =>
            {
                IsLoginClose = false;
            };
           
        }

        private void BtnLogin_Click(object sender, RoutedEventArgs e)
        {
            var selectedMethod = LoginMethodComboBox.SelectedItem as ComboBoxItem;
            if (selectedMethod.Content.ToString() == "账号密码" ? PwdLogin() : CardLogin())
            {
                IsLogin = true;
                var user = BaseDA.GetUser_suCardNum(cardstr);
                var role = BaseDA.GetRole(user.suSRID);
                var mainWindow = ((MainWindow)App.Current.MainWindow);
                mainWindow.Role = role.srBriefIntroduction;
                mainWindow.CardNum = user.suCardNum;
                if (!string.IsNullOrEmpty(role.srRoleDetail))
                {
                    var rs = JsonConvert.DeserializeObject<List<UserRole>>(role.srRoleDetail);
                    if (rs != null && rs.Any())
                    {
                        RoleHelper.roleHash.Clear();
                        RoleHelper.ReleaseRole();
                        foreach (var roleDetail in rs)
                        {
                            RoleHelper.roleHash.Add(roleDetail);
                        }
                    } 
                }
               
                GlobalPara.ShowSnackbar("提示", $"{(LoginMethodComboBox.SelectedValue as ComboBoxItem).Content}-->{role.srBriefIntroduction}:{user.suName} 卡号:{user.suCardNum} 登录成功", true);
                if (IsLoginClose)
                {
                    ConfirmToClose = true;
                    GlobalPara.ShowSnackbar("提示", $"[{user.suName}][{user.suCardNum}]关闭程序成功！", true);
                    mainWindow.Close();
                    Application.Current.Shutdown();
                    return;
                }
                NavigateView?.Invoke(CachePageTag);
                OnLogin?.Invoke(true);
            }
        }
        private void LoginMethodComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (AccountAndPwdLoginPanel == null || CardLoginPanel == null)
                return;
            var selectedMethod = LoginMethodComboBox.SelectedItem as ComboBoxItem;
            if (selectedMethod != null)
            {
                switch (selectedMethod.Content.ToString())
                {
                    case "账号密码":
                        AccountAndPwdLoginPanel.Visibility = Visibility.Visible;
                        CardLoginPanel.Visibility = Visibility.Collapsed;
                        BtnLogin.Visibility = Visibility.Visible;
                        break;
                    case "刷卡":
                        AccountAndPwdLoginPanel.Visibility = Visibility.Collapsed;
                        CardLoginPanel.Visibility = Visibility.Visible;
                        BtnLogin.Visibility = Visibility.Collapsed;
                        CardNum.Focus();
                        break;
                    default:
                        break;
                }
            }
        }
        private void PasswordBox_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                BtnLogin_Click(null, null);
            }
        }
        bool PwdLogin()
        {
            if (string.IsNullOrEmpty(AccountNum.Text) || string.IsNullOrEmpty(Password.Password))
            {
                ShowSnackbar?.Invoke("提示", "账号或密码不能为空", false);
                return false;
            }
            var user = GlobalPara.BaseDA.GetUser_AccountNum(AccountNum.Text);
            if (user == null)
            {
                ShowSnackbar?.Invoke("提示", "用户不存在", false);
                return false;
            }
            else
            {
                MD5 md5 = MD5.Create();
                string pwdmd5 = BitConverter.ToString(md5.ComputeHash(Encoding.UTF8.GetBytes(user.suCardNum + user.suAccountNum + Password.Password))).Replace("-", null).ToLower();
                if (pwdmd5 == user.suPwd)
                {
                  
                    MainWindow mainWindow = (MainWindow)Application.Current.MainWindow;
                    mainWindow.UserName = user.suName;
                    cardstr = user.suCardNum;
                    MainWindow.Jurisdiction = int.Parse(BaseDA.GetRole(user.suSRID).srJurisdiction);
                    return true;
                }
                else
                {
                    ShowSnackbar?.Invoke("提示", "密码错误", false);
                    return false;
                }
            }

        }
        bool CardLogin()
        { 
            var user = GlobalPara.BaseDA.GetUser_suCardNum(cardstr);
            if (user == null)
            {
                ShowSnackbar?.Invoke("提示", "用户不存在", false);
                return false;
            }
            else
            { 
                MainWindow mainWindow = (MainWindow)Application.Current.MainWindow;
                mainWindow.UserName = user.suName;
                MainWindow.Jurisdiction = int.Parse(BaseDA.GetRole(user.suSRID).srJurisdiction);
                cardstr = "";
                return true;
            }
        }
        private void CardNum_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (starttime >= DateTime.Now.AddSeconds(-2))
                {
                    if (cardstr.Length >= 10)
                    {
                        if (cardstr.Length==10)
                        {
                            foreach (char c in cardstr)
                            {
                                if (c < '0' || c > '9')
                                {
                                    cardstr = "";
                                    starttime = new DateTime();
                                    return;
                                }
                            }
                            BtnLogin_Click(null, null);
                        }
                        var s = cardstr.Split('\r');
                        foreach (var item in s)
                        {
                            if (item.Length == 10)
                            {
                                cardstr = item;
                                BtnLogin_Click(null, null);
                            }
                        }
                    }
                    else
                    {
                        cardstr = "";
                        starttime = new DateTime();
                        return;
                    }
                }
                else
                {
                    cardstr = "";
                    starttime = new DateTime();
                }
            }
        } 
        private void Grid_KeyDown(object sender, KeyEventArgs e)
        {
            CardNum.Focus();
        }
        private DateTime starttime;
        private DateTime endtime ;
        private string cardstr = "";
        private void CardNum_PreviewTextInput(object sender, TextCompositionEventArgs e)
        { 
            if (starttime == endtime)
                starttime = DateTime.Now;
            cardstr += e.Text;
        }
    }
}
