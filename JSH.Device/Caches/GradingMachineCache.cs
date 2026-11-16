using DataBase.Entity;
using System.Collections.ObjectModel;

namespace JSH.Device.Caches
{
    /// <summary>
    /// 分档机运行缓存：电芯显示数据 + 托盘条码数组
    /// 流程步、Trays(托盘电芯数据) 已迁移到 GradingMachineVM，不保存到 json
    /// </summary>
    public class GradingMachineCache : CacheBase
    {
        /// <summary>分档前电芯(6个，3把读码器x2)</summary>
        public ObservableCollection<CellDataModel> PreCells { get; set; } = new ObservableCollection<CellDataModel>();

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

        /// <summary>12 个托盘条码（独立保存托盘条码，索引 0-11 对应托盘 1-12）</summary>
        public string[] TrayBatteryCodes { get; set; } = new string[12];

        /// <summary>
        /// 写入指定托盘条码并通知界面刷新。    //2026-11-16
        /// string[] 本身不发变更通知，直接赋值 TrayBatteryCodes[i] 界面不会更新，
        /// 必须再触发一次 TrayBatteryCodes 属性变更通知，绑定 {Binding TrayBatteryCodes[i]} 才会重新读取。
        /// </summary>
        public void SetTrayBatteryCode(int index, string code)
        {
            if (TrayBatteryCodes == null || index < 0 || index >= TrayBatteryCodes.Length) return;
            TrayBatteryCodes[index] = code;
            OnPropertyChanged(nameof(TrayBatteryCodes));
        }
    }
}
