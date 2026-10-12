using Communication.Configs;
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
using Utility.Extensions;

namespace JSH.Device
{
    /// <summary>
    /// LocalDbSetWindow.xaml 的交互逻辑
    /// </summary>
    public partial class LocalDbSetWindow : Window,INotifyPropertyChanged
    {
        private SystemConfig systemConfig = new SystemConfig();

        public event PropertyChangedEventHandler PropertyChanged;

        public bool InDesignMode => (bool)(DesignerProperties.IsInDesignModeProperty.GetMetadata(typeof(DependencyObject)).DefaultValue);
        protected void OnPropertyChanged([CallerMemberName] string propertyName = null)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }
        protected virtual bool SetProperty<T>(ref T member, T value, [CallerMemberName] string propertyName = null)
        {
            if (EqualityComparer<T>.Default.Equals(member, value))
            {
                return false;
            }

            member = value;
            OnPropertyChanged(propertyName);
            return true;
        }
        public SystemConfig SystemConfig
        {
            get => InDesignMode ? systemConfig : systemConfig = GlobalPara.Config; set
            {
                SetProperty(ref systemConfig, value);
            }
        }
        public LocalDbSetWindow()
        {
            InitializeComponent();
            DataContext = this;
            Loaded += LocalDbSetWindow_Loaded;
            Closing += LocalDbSetWindow_Closing;
        }

        private void LocalDbSetWindow_Closing(object sender, CancelEventArgs e)
        {
            GlobalPara.Config = SystemConfig;
            DialogResult = GlobalPara.BaseDA.TestConnected().IsSuccess;
        }

        private void LocalDbSetWindow_Loaded(object sender, RoutedEventArgs e)
        {
            SystemConfig = GlobalPara.Config  ;
            
        }

        private void BtnTest_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.BaseDA.SetConnStr(SystemConfig.SqliteDBConfig);
            var result = GlobalPara.BaseDA.TestConnected();
            MessageBox.Show($"连接{result.IsSuccess.GetBoolString()},{result.Message}");
        }

        private void BtnSave_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }
    }
}
