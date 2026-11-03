using DataBase.Entity;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.ViewModel;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Caches
{
    /// <summary>
    /// 电表实时数据项(需求 §2 点位表 DBD36~132/208~304，不存本地数据库，实时读取显示)
    /// </summary>
    public class MeterItem : ViewModelBase
    {
        private string title;
        private float value;
        public string Title { get => title; set => SetProperty(ref title, value); }
        public float Value { get => value; set => SetProperty(ref this.value, value); }
    }
    public class ConstraintMachineCache: CacheBase
    {
        private string trayCode1;
        public string TrayCode1 { get { return trayCode1; } set { SetProperty(ref trayCode1, value); } }
        private string trayCode2;
        public string TrayCode2 { get { return trayCode2; } set { SetProperty(ref trayCode2, value); } }

        public ObservableCollection<CellDataModel> TrayCell1 { get; set; } = new ObservableCollection<CellDataModel>();
        public ObservableCollection<CellDataModel> TrayCell2 { get; set; } = new ObservableCollection<CellDataModel>();
        public int[] trayScanStep = new int[2];
        public string[] pendingScanCode = new string[2];

        public int[] outTrayStep = new int[2];
        public int[] outTrayResult=new int[2];

        // ===== Float 显示属性(需求 §1.2/§7.2，中间区显示) =====
        private float l1Press;
        public float L1Press { get => l1Press; set => SetProperty(ref l1Press, value); }
        private float l1Stroke;
        public float L1Stroke { get => l1Stroke; set => SetProperty(ref l1Stroke, value); }
        private float l1AxisPos;
        public float L1AxisPos { get => l1AxisPos; set => SetProperty(ref l1AxisPos, value); }
        private float l1AxisPress;
        public float L1AxisPress { get => l1AxisPress; set => SetProperty(ref l1AxisPress, value); }
        private float l2AxisPos;
        public float L2AxisPos { get => l2AxisPos; set => SetProperty(ref l2AxisPos, value); }
        private float l2AxisPress;
        public float L2AxisPress { get => l2AxisPress; set => SetProperty(ref l2AxisPress, value); }
        public ObservableCollection<MeterItem> L1ThreePhaseMeter { get; } = new ObservableCollection<MeterItem>();
        /// <summary>一层单相电表(电压/电流/有功/无功/视在功率/功率因数)</summary>
        public ObservableCollection<MeterItem> L1SinglePhaseMeter { get; } = new ObservableCollection<MeterItem>();
        /// <summary>二层三相电表</summary>
        public ObservableCollection<MeterItem> L2ThreePhaseMeter { get; } = new ObservableCollection<MeterItem>();
        /// <summary>二层单相电表</summary>
        public ObservableCollection<MeterItem> L2SinglePhaseMeter { get; } = new ObservableCollection<MeterItem>();
    }
}
