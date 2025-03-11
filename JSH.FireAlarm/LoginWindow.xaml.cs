using JSH.FireAlarm.Tools;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using System.Windows.Threading;

namespace JSH.FireAlarm
{
    /// <summary>
    /// LoginWindow.xaml 的交互逻辑
    /// </summary>
    public partial class LoginWindow : Window
    {
        private DateTime starttime;
        private DateTime endtime;
        private string cardstr = "";
        private string userName;
        private string userCard;

        public string UserName { get => userName; set => userName = value; }
        public string UserCard { get => userCard; set => userCard = value; }

        public  bool IsLogin { get; set; }
        public LoginWindow()
        {
            InitializeComponent();
            Loaded += LoginWindow_Loaded;
            var timeTick = new DispatcherTimer()
            {
                Interval = TimeSpan.FromSeconds(3),
            };
            timeTick.Tick += (s, e) =>
            {
                CardNum.Focus();
                //if (IsLogin)
                //{
                //    //timeTick.Stop();
                //}
            };
            timeTick.Start();
        }

        private void LoginWindow_Loaded(object sender, RoutedEventArgs e)
        {
            TbInfo.Text = $"登录成功后，将取消顶端显示，{GlobalPara.Config.MansualInvoResetTime}分钟后自动恢复";
            LoginMethodComboBox.SelectedIndex = GlobalPara.Config.LoginType - 1;
            if (LoginMethodComboBox.SelectedIndex == 1)
                CardNum.Focus();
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
                        GlobalPara.Config.LoginType = 1;
                        break;
                    case "刷卡":
                        AccountAndPwdLoginPanel.Visibility = Visibility.Collapsed;
                        CardLoginPanel.Visibility = Visibility.Visible;
                        BtnLogin.Visibility = Visibility.Collapsed;
                        CardNum.Focus();
                        GlobalPara.Config.LoginType = 2;

                        break;
                    default:
                        break;
                }
            } 
            GlobalPara.Config = GlobalPara.Config;
        }
        private void Grid_KeyDown(object sender, KeyEventArgs e)
        {
            CardNum.Focus();
        }
        private void CardNum_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (starttime >= DateTime.Now.AddSeconds(-2))
                {
                    if (cardstr.Length >= 10)
                    {
                        if (cardstr.Length == 10)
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

        private void PasswordBox_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                BtnLogin_Click(null, null);
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }

        private void BtnLogin_Click(object sender, RoutedEventArgs e)
        {
            if (Login())
            {
                IsLogin = true;
                Close();
            }
        }

        private bool Login()
        {
       
            LoginData data = new LoginData(); ;
            if (LoginMethodComboBox.SelectedIndex == 0)
            {
                if (string.IsNullOrEmpty(AccountNum.Text) || string.IsNullOrEmpty(Password.Password))
                {
                    MessageBox.Show("账号或密码不能为空", "提示");
                    return false;
                }
                data.UserName = AccountNum.Text;
                data.PassWord = Password.Password;
            }
            else
            {
                data.CardNum = cardstr;
            }
            
            var result = GlobalPara.WMSApi.Login(data);
            if (!result.Success)
            {
                MessageBox.Show($"登录失败: [{ data.CardNum}]{result.code}.{result.msg}");
            }
            UserName = data.UserName;
            UserCard  = data.CardNum;
            return result.Success;
        }

        private void CardNum_PreviewTextInput(object sender, TextCompositionEventArgs e)
        {
            if (starttime == endtime)
                starttime = DateTime.Now;
            cardstr += e.Text;
        }
    }
}
