
using JSH.Device.Configs;
using JSH.Device.Configs.FullScanConfig;
using JSH.Device.Configs.OCVConfig;
using System;
using System.Collections.Generic;
using System.IO;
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
using Utility;

namespace JSH.Device.View
{
    /// <summary>
    /// FullScanView.xaml 的交互逻辑
    /// </summary>
    public partial class FullScanView 
    {
        public FullScanView()
        {
            InitializeComponent(); //每次页面加载都会调用
            Loaded += (s, e) =>
            {
                //加载时都重写读取一次配置文件
                Config = JsonHelper.ReadJson<FullscanConfig>(ConfigPath, true);
              
            };
            BtnConfig.Click += BtnConfig_Click;
        }

        private void BtnConfig_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("12", new View.InternalView.DeviceConfigData()
            {
                Config = Config,
                FilePath = ConfigPath,
            });
        }

        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_FullScanConfig.json";

        public ConfigBase Config { get; private set; }

        protected override void Run()
        {
            throw new NotImplementedException();
        }

        protected override bool SelfCheck()
        {
            throw new NotImplementedException();
        }

        protected override bool Stop()
        {
            throw new NotImplementedException();
        }
    }
}
