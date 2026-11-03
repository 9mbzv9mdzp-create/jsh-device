using JSH.Device.Controls;
using System.Windows.Controls;

namespace JSH.Device.View
{
    /// <summary>
    /// 分档机上位机
    /// 设备：分档前(PLC1)+分档后(PLC2)双PLC，共用一个视图
    /// 读码器：分档前3把电芯枪(每把2电芯)；分档后6把电芯枪(2组x3把)+12把托盘枪
    /// 交互：DB150(PLC→PC) / DB151(PC→PLC) 请求-响应握手
    /// 说明：IAutoInjectInstance 标记接口——App启动时反射扫描注册为DI单例，导航时按TargetPageType解析
    /// </summary>
    public partial class GradingMachineView : UserControl, IAutoInjectInstance
    {
        public GradingMachineView()
        {
            InitializeComponent();
        }
    }
}
