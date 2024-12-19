using SG_MODBUS_TCP;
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

namespace RFIDTest.View
{
    /// <summary>
    /// RFID_TCPView.xaml 的交互逻辑
    /// </summary>
    public partial class RFID_TCPView : UserControl, INotifyPropertyChanged
    {
        public RFID_TCPView()
        {
            InitializeComponent();
            DataContext = this;
        }

        public string InfoMsg
        {
            get => infoMsg; set
            {
                infoMsg = value;
                OnPropertyChanged();
            }
        }
        public string DeviceID { get; set; } = "0";
        private StringBuilder sbInfo = new StringBuilder();
        private List<string> cacheMsg = new List<string>();
        protected void OnPropertyChanged([CallerMemberName] string propertyName = null)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }

        protected void ShowMsg(string msg)
        {
            MsgHandle(ref sbInfo, msg);
            InfoMsg = sbInfo.ToString();
        }

        private void MsgHandle(ref StringBuilder sb, string msg)
        {
            sb.Insert(0, $"{DateTime.Now:HH:mm:ss:ff}:{msg}\n");
            if (sb.Length > 5000)
            {
                int lengthToRemove = Math.Min(1000, sb.Length - 1000);
                sb.Remove(2500, lengthToRemove);
            }
        }
        private string infoMsg;

        public event PropertyChangedEventHandler PropertyChanged;

        public Action<string> ReadReuslt;
        public string IP
        {
            get => iP; set
            {
                iP = value; OnPropertyChanged();
            }
        }
        public int Port
        {
            get => port; set
            {
                port = value; OnPropertyChanged();
            }
        }
        public int ModType { get => modType; set { modType = value; OnPropertyChanged(); } }
        Sygole.RfidReader.RfidReader reader = new Sygole.RfidReader.RfidReader();
        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
             var result = reader.Connect(IP, Port);
            ShowMsg($"连接{result}");
        }

        private void Button_Click_2(object sender, RoutedEventArgs e)
        {
            Read();

        }
        bool breakRead = false;
        private void BtnContinueRead_Click(object sender, RoutedEventArgs e)
        {
            if (!breakRead)
            {
                breakRead = true;
                Task.Run(async () =>
                {
                    while (breakRead)
                    {
                        try
                        {
                            Read();

                        }
                        catch (Exception ex)
                        {

                            ShowMsg(ex.Message);
                        }
                        await Task.Delay(500);
                    }
                });
            }
            else
            {
                breakRead = false;
            }
        }
        int maxLeght = 15;
        private string iP = "192.168.11.110";
        private int port = 3001 ;
        private int modType;

        private void Read()
        {
            byte[] datas_r = new byte[35];//这里的大小等于PDA写入的大小 
            var result = reader.ReadBytes(byte.Parse(DeviceID), 0, 0, 35, ref datas_r);//这里同理，起始地址为0-35
            string value = string.Empty;
            if (result == Sygole.RfidReader.Status_enum.SUCCESS)
            {
                ShowMsg($"读取站号[{DeviceID}]数据成功:{value = Encoding.UTF8.GetString(datas_r)}");
            }
            else
            {
                ShowMsg($"读取[{DeviceID}]数据失败{result}");
            }
            ReadReuslt?.Invoke($"{result}:{value}");
        } 
    }
}
