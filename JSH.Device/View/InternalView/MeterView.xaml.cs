using Communication.Base;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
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
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace JSH.Device.View.InternalView
{
    /// <summary>
    /// MeterView.xaml 的交互逻辑
    /// </summary>
    public partial class MeterView 
    {
        private CommunicationBase communication;
        private ObservableCollection<wcs_ocv_meter> metemerConfig;

        public ObservableCollection<wcs_ocv_meter> MetemerConfig { get => metemerConfig; set => SetProperty(ref metemerConfig, value); }


        public MeterView()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                MetemerConfig = new ObservableCollection<wcs_ocv_meter>()
            {
                    new wcs_ocv_meter()
                    {
                        Description ="这是一个指令",
                        SignalName ="发送量程",
                        SingalCommand =":FENDC",
                        MeterType = "BT4560"
                    },
                    new wcs_ocv_meter()
                    {
                        Description ="这是一个指令",
                        SignalName ="设置触发模式",
                        SingalCommand =":FENDC",
                        MeterType = "BT4560"
                    }
            };
            }
            else
            {
                MetemerConfig = new ObservableCollection<wcs_ocv_meter>(GlobalPara.BaseDA.GetMeters().Where(a => a.MeterType == type));
            }
        }



        private void Button_Click(object sender, RoutedEventArgs e)
        {
            if (!(sender is Button btn)) return;
            if (btn.Tag == null) return;

            communication.Write(new Communication.WriteFormat() { Address = btn.Tag.ToString() });

            MessageBox.Show(sender.ToString());
        }
    }
}
