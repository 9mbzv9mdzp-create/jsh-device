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
using Utility.Extensions;

namespace JSH.Device.View.InternalView
{
    public class MeterData
    {
        public string MeterType { get; set; }
        public CommunicationBase Communication { get; set; }
    }
    /// <summary>
    /// MeterView.xaml 的交互逻辑
    /// </summary>
    public partial class MeterView 
    {
        private CommunicationBase communication;
        private ObservableCollection<wcs_ocv_meter> metemerConfig;

        public ObservableCollection<wcs_ocv_meter> MetemerConfig { get => metemerConfig; set => SetProperty(ref metemerConfig, value); }

        public MeterData Data { get; set; }
        public MeterView()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is MeterData data))
                {
                    ShowMsg("加载失败,传入的DataContext不是 `MeterData`");
                    return;
                }
                if (data.Communication == null)
                {
                    ShowMsg("加载失败,传入空的通讯对象");
                    return;
                }
                Data = data;
                communication = data.Communication;
                MetemerConfig = new ObservableCollection<wcs_ocv_meter>(GlobalPara.BaseDA.GetMeters().Where(a => a.MeterType == Data.MeterType));

            };
            if (InDesignMode)
            {
                MetemerConfig = new ObservableCollection<wcs_ocv_meter>()
            {
                    new wcs_ocv_meter()
                    {
                        Description ="这是一个指令",
                        SignalName ="发送量程",
                        SingalWriteCommand =":FENDC",
                        MeterType = "BT4560"
                    },
                    new wcs_ocv_meter()
                    {
                        Description ="这是一个指令",
                        SignalName ="设置触发模式",
                        SingalWriteCommand =":FENDC",
                        MeterType = "BT4560"
                    }
            };
            }
        
        }



        private void Button_Click(object sender, RoutedEventArgs e)
        {
            if (!(sender is Button btn)) return;
            if (btn.Tag == null) return;
            if (!(btn.Tag is wcs_ocv_meter data)) return;

            ShowMsg($"写入:{data.SingalWriteCommand}");
            var result = communication.Write(data.SingalWriteCommand);
            ShowMsg($"结果:{result.Message},{result.IsSuccess.GetBoolString()}");
            if (!string.IsNullOrWhiteSpace(data.SingalReadCommand))
            {
                var read = communication.Read(data.SingalReadCommand);
                ShowMsg($"读取:{read}");
            }
        }
    }
}
