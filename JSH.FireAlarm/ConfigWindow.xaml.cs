using JSH.FireAlarm.Configs;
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
using Utility;

namespace JSH.FireAlarm
{
    /// <summary>
    /// ConfigWindow.xaml 的交互逻辑
    /// </summary>
    public partial class ConfigWindow : Window
    {
        public ConfigWindow()
        {
            InitializeComponent();
            Loaded += ConfigWindow_Loaded;
            Closing += ConfigWindow_Closing;
            KeyDown += ConfigWindow_KeyDown;
            Config = new SystemConfig();
        }

        private void ConfigWindow_KeyDown(object sender, KeyEventArgs e)
        {
           if(e.Key == Key.F1)
            {
                Close(); 
            }
        
        }

        private void ConfigWindow_Closing(object sender, System.ComponentModel.CancelEventArgs e)
        {
            if (!JsonHelper.CheckSameObject(Config, GlobalPara.ConfigPath))
            {
                GlobalPara.Config = Config;
            }
        }

        public SystemConfig Config { get; set; }
        
        private void ConfigWindow_Loaded(object sender, RoutedEventArgs e)
        {
            Config = GlobalPara.Config;
            DataContext = this;

        }
    }
}
