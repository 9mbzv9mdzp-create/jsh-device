using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_capacitystacking_test
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        /// <summary>
        /// 托盘类型：（1：组盘1、2：组盘2）
        /// </summary>
        public int TrayType { get; set; }
        public string TrayCode { get; set; }
        public int ChannelNo { get; set; }
        public string BatteryCode { get; set; }
        public string Result { get; set; }
        public DateTime? TestTime { get; set; }
    }
    public class wcs_capacitystacking_h : wcs_stacking_h { }
}
