using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using DataBase.DAL;
using DataBase.Entity;
using JSH.Device.Caches;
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
    /// CapacityStackRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class SortingMachineView : UserControl, IAutoInjectInstance
    {
        
        public SortingMachineView() 
        {
            InitializeComponent();
        }
      

    }
}
