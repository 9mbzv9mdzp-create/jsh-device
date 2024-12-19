using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Reflection;
using System.Reflection.Emit;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using RFIDTest.View;
using SG_MODBUS_TCP;

namespace RFIDTest
{
    /// <summary>
    /// MainWindow.xaml 的交互逻辑
    /// </summary>
    public partial class MainWindow : Window, INotifyPropertyChanged
    {
        public MainWindow()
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

        public int ModType { get; set; }
        int modeBusCount = 1;
        int tcpCount = 1;
        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            if (ModType == 0)
            {
                RFID_ModbusView rm = new RFID_ModbusView();
                TabItem item = new TabItem();
                item.Content = rm;
                item.Header = $"RFID_Modbus_{modeBusCount}_"+"{0}";
                item.Tag = $"RFID_Modbus_{modeBusCount}_"+"{0}";
                rm.ReadReuslt = (result) =>
                {
                    Application.Current.Dispatcher.Invoke(() =>
                    {
                        string header = item.Tag.ToString();
                        item.Header = string.Format(header, result);
                    });
                

                };
                modeBusCount++;
                Tc.Items.Add(item);
            }
            else
            {
                RFID_TCPView rm = new RFID_TCPView();
                TabItem item = new TabItem();
                item.Content = rm;
                item.Header = $"RFID_TCP_{tcpCount}_" + "{0}";
                item.Tag = $"RFID_TCP_{tcpCount}_" + "{0}";
                rm.ReadReuslt = (result) =>
                {
                    Application.Current.Dispatcher.Invoke(() =>
                    {
                        string header = item.Tag.ToString();
                        item.Header = string.Format(header, result);//  header + "_" + result;
                    });
                };
                tcpCount++;
                Tc.Items.Add(item);
            }
        }

     
      
    }
}
