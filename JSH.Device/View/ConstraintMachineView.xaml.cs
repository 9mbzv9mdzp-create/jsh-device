using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using DataBase.DAL;
using DataBase.Entity;
using JSH.Device.Caches;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.ViewModel;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Data;
using System.IO;
using System.Linq;
using System.Web.Caching;
using System.Windows;
using System.Windows.Controls;
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{

    /// <summary>
    /// 拘束机上位机
    /// 设备：上下两层拘束机，一层加拘束、二层解拘束，各一个 32 通道托盘工位 + 两把独立扫码枪
    /// 工艺：一层=夹拘束，二层=解拘束（需求 §1.5，由层固定）
    /// 交互：DB150(PLC→PC) 与 DB151(PC→PLC) 请求-响应握手（规则 3）
    /// 持久化：工位级缓存 ConstraintTrayCache.json(两层托盘条码，WriteCache 落盘) + 通道级 MySQL
    ///          (wcs_capacitystacking_test 通道电芯绑定；wcs_constraint_test 出盘测试数据，需求 §6.3)
    /// 架构：严格保留 DeviceControl 生命周期 + xxxStep/xxxResult 状态机范式；
    ///       两层扫码/出盘采用 for 循环 + 数组步次实现并发
    /// </summary>
    public partial class ConstraintMachineView: UserControl, IAutoInjectInstance
    {
        public ConstraintMachineView()
        {
            InitializeComponent();
        }
    }
}
