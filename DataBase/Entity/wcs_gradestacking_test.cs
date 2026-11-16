using SqlSugar;
using System;

namespace DataBase.Entity
{
    /// <summary>
    /// 分档机当前组盘托盘电芯数据（正在组装，界面绑定用）
    /// 结构与 wcs_gradestacking_h 一致，区别在于 h 是历史存档
    /// </summary>
    public class wcs_gradestacking_test : CellDataModel
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }

        /// <summary>托盘编号 1-12（与界面托盘1-12一致）    //2026-11-16</summary>
        public int TrayType { get; set; }

        /// <summary>托盘条码</summary>
        public string TrayCode { get; set; }

        /// <summary>记录写入/更新时间</summary>
        public DateTime? TestTime { get; set; }
    }
}
