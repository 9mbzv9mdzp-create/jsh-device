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

namespace JSH.FireAlarm
{
    /// <summary>
    /// ExcpetionWindow.xaml 的交互逻辑
    /// </summary>
    public partial class ExcpetionWindow : Window
    {
        public ExcpetionWindow(string info)
        {
            InitializeComponent();
            App.Current.Dispatcher.Invoke(new Action(() => { 
                TbInfo.Text = info;
            }));
        }

        private void BtnClose_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }
    }
}
