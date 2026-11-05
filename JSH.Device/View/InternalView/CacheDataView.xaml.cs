using JSH.Device.Caches;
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
using Utility;

namespace JSH.Device.View.InternalView
{
    public class CacheDataViewData
    {
        public CacheBase Cache { get; set; } =new PalletRobotCache();
        public bool CanSave { get; set; }
        public string Path { get; set; }
        public Action SaveCallback { get; set; }
    }
    /// <summary>
    /// CacheDataView.xaml 的交互逻辑
    /// </summary>
    public partial class CacheDataView : Window
    {
        public CacheDataView()
        {
            InitializeComponent();
            Loaded += CacheDataView_Loaded;
           
           
        }

        private void CacheDataView_Loaded(object sender, RoutedEventArgs e)
        {
            DataContext = this;
        }

        public CacheDataViewData Data { get; set; }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            JsonHelper.WriteJson(Data.Cache, Data.Path);
            Data.SaveCallback();
            this.Close();
        }
    }
}
