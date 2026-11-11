using DataBase.Entity;
using JSH.Device.Controls;
using JSH.Device.ViewModel;
using System.Collections.ObjectModel;

namespace JSH.Device.Caches
{
    /// <summary>
    /// 分档机运行缓存：两个PLC各自的步次状态机 + 电芯/托盘条码显示数据
    /// 步次约定：0=空闲/新请求 1=扫码中 2=处理并响应 9=已响应(NG)等待PLC撤请求
    /// </summary>
    public class GradingMachineCache : CacheBase
    {
        // ===== 分档前(PLC1) =====
        /// <summary>分档前电芯扫码步次(单次请求，一组6个电芯)</summary>
        public int preCellScanStep;

        /// <summary>分档前电芯(6个，3把读码器x2)</summary>
        public ObservableCollection<CellDataModel> PreCells { get; set; } = new ObservableCollection<CellDataModel>();

        // ===== 分档后(PLC2) =====
        /// <summary>分档后电芯扫码步次[组0=电芯1, 组1=电芯2]</summary>
        public int[] postCellScanStep = new int[2];
        /// <summary>分档后电芯移位步次[组0/组1]</summary>
        public int[] postCellMoveStep = new int[2];
        /// <summary>托盘扫码步次[12]</summary>
        public int[] trayScanStep = new int[12];
        /// <summary>托盘出盘步次[12]</summary>
        public int[] trayOutStep = new int[12];
        /// <summary>上爪步次[6]</summary>
        public int[] gripOnStep = new int[6];
        /// <summary>下爪步次[6]</summary>
        public int[] gripOffStep = new int[6];

        /// <summary>分档后电芯组1(6个)</summary>
        public ObservableCollection<CellDataModel> PostCells1 { get; set; } = new ObservableCollection<CellDataModel>();
        /// <summary>分档后电芯组2(6个)</summary>
        public ObservableCollection<CellDataModel> PostCells2 { get; set; } = new ObservableCollection<CellDataModel>();

        /// <summary>抓取位1(6个,移位后暂存)</summary>
        public ObservableCollection<CellDataModel> GrabCells1 { get; set; } = new ObservableCollection<CellDataModel>();
        /// <summary>抓取位2(6个,移位后暂存)</summary>
        public ObservableCollection<CellDataModel> GrabCells2 { get; set; } = new ObservableCollection<CellDataModel>();
        /// <summary>机器人夹爪(6个)</summary>
        public ObservableCollection<CellDataModel> ClawCells { get; set; } = new ObservableCollection<CellDataModel>();

        /// <summary>12个托盘(索引0-11对应托盘1-12)</summary>
        public ObservableCollection<TrayInfo> Trays { get; set; } = new ObservableCollection<TrayInfo>();
    }

    /// <summary>
    /// 单个托盘的显示数据：托盘条码/状态 + 电芯矩阵
    /// </summary>
    public class TrayInfo : ViewModelBase
    {
        private string trayCode = "";
        /// <summary>托盘条码</summary>
        public string TrayCode { get { return trayCode; } set { SetProperty(ref trayCode, value); } }

        private int state;
        /// <summary>托盘状态(0无 1OK 4NG，与电芯状态着色规则一致)</summary>
        public int State { get { return state; } set { SetProperty(ref state, value); } }

        ObservableCollection<CellDataModel> cells = new ObservableCollection<CellDataModel>();

        /// <summary>托盘内电芯矩阵(数量由配置TrayCellCount决定)</summary>
        public ObservableCollection<CellDataModel> Cells
        {
            get { return cells; }
            set { SetProperty(ref cells, value); }
        }
    }
}
