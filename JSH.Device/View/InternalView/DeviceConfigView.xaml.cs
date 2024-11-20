using JSH.Device.Configs;
using JSH.Device.Controls;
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
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace JSH.Device.View.InternalView
{
    public class DeviceConfigData
    {
        public ConfigBase Config { get; set; }
    }
    /// <summary>
    /// DeviceConfigView.xaml 的交互逻辑
    /// </summary>
    public partial class DeviceConfigView : VMControl,IAutoInjectTransient
    {
        private DeviceConfigData data;

        public DeviceConfigData Data { get => data; set => SetProperty(ref data,value); }
        public DeviceConfigView()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is DeviceConfigData data))
                {
                    ShowError("加载失败,传入的DataContext不是 `DeviceConfigData`");
                    return;
                }
                if (data.Config == null)
                {
                    ShowError("加载失败,传入空的配置对象");
                    return;
                }
                Data = data;

            };
        }
    }
}
