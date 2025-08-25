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

namespace JSH.Device.View
{
    /// <summary>
    /// PickRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class PickRobotView : DeviceControl
    {
        public PickRobotView()
        {
            InitializeComponent();
        }
        protected override bool SelfCheck()
        {
            throw new NotImplementedException();
        }

        protected override bool Stop()
        {
            throw new NotImplementedException();
        }

        protected override void Run()
        {
            throw new NotImplementedException();
        }

        public override string ConfigPath => throw new NotImplementedException();
    }
}
