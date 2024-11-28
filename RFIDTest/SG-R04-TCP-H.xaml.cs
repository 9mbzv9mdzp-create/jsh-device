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
using System.Windows.Shapes;

namespace RFIDTest
{
    /// <summary>
    /// SG_R04_TCP_H.xaml 的交互逻辑
    /// </summary>
    public partial class SG_R04_TCP_H : Window,INotifyPropertyChanged
    {
        public SG_R04_TCP_H()
        {
            InitializeComponent();
            DataContext = this;
            //myReader.CreateMast("192.168.1.10", 502);
        }

        public string InfoMsg
        {
            get => infoMsg; set
            {
                infoMsg = value;
                OnPropertyChanged();
            }
        }
        public string DeviceID { get; set; } = "00";
        public int SelectIndex { get; set; } = 0;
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
         
        Sygole.RfidReader.RfidReader reader = new Sygole.RfidReader.RfidReader();
        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            //var result = myReader.CreateMast("192.168.1.10", 3001);
           var  result = reader.Connect("192.168.1.10", 3001);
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

        private void Read()
        { 
            byte[] datas_r =  new byte[35];//这里的大小等于PDA写入的大小 
           var result = reader.ReadBytes(byte.Parse(DeviceID), 0, 0, 35, ref datas_r);//这里同理，起始地址为0-35

            if (result ==    Sygole.RfidReader.Status_enum.SUCCESS)
            {
                ShowMsg($"读取站号[{DeviceID}]数据成功:{Encoding.UTF8.GetString(datas_r)}");
            }
            else
            {
                ShowMsg($"读取[{DeviceID}]数据失败{result}");
            }
        }
    }
}
