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
    /// RobotView.xaml 的交互逻辑
    /// </summary>
    public partial class RobotView :  DeviceControl
    {
        public override string ConfigPath => throw new NotImplementedException();

        public RobotView():base()
        {
            InitializeComponent();

            ShowMsg("机器人请求上爪，回复机器人上爪[401]");
            ShowMsg("机器人回复下爪，回复机器人上爪[101]");
            ShowMsg("机器人请求上爪，回复机器人上爪[501]");
            ShowMsg("机器人请求下爪，回复机器人上爪[301]");
        }

        protected override bool SelfCheck()
        {
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            ShowError("停止运行！");
            return true;
        }

        protected override void Run()
        {
            ShowMsg($"运行中{Guid.NewGuid()}");
        }
    }
}
