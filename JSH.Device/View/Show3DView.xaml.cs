using Controls;
using JSH.Device.Controls; 
using System;
using System.Collections.Generic;
using System.Diagnostics;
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
 

namespace JSH.Device.View
{
    /// <summary>
    /// Show3DView.xaml 的交互逻辑
    /// </summary>
    public partial class Show3DView : UserControl, IAutoInjectInstance
    {
        public Show3DView()
        {
            InitializeComponent();
            Loaded += JushuView_Loaded;
            SizeChanged += JushuView_SizeChanged;
            _host.Child = unity = new UnityApp();
        }

        private void JushuView_Loaded(object sender, RoutedEventArgs e)
        {
            //var handle = GridMain.GetControlHandle();
            //op = new Utility.Win32Helper.OpenProgram(handle, @"D:\u3d\Digital6000Release\Digital6000.exe");


          
          
        }
        UnityApp unity;
        private void JushuView_SizeChanged(object sender, SizeChangedEventArgs e)
        { 
            //if(unity != null)
            //{
            //    unity.Width = (int)GridMain.ActualWidth;
            //    unity.Height = (int)GridMain.ActualHeight;
            //} 
        }

 

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            unity.StartUnityApp();

        }
   

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            try
            {
                unity.Kill();
              
            }
            catch (Exception ex)
            {
                MessageBox.Show($"错误：{ex}");
            }
        }

        private void Button_Click_2(object sender, RoutedEventArgs e)
        {
            try
            {
                unity.ActivateWindow();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"错误：{ex}");
            }
        }

        private void Button_Click_3(object sender, RoutedEventArgs e)
        {
            try
            {
                unity.DeactivateWindow();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"错误：{ex}");
            }
        }
    }
}
