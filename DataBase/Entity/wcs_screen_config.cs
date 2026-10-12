using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_screen_config
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; } 
        public string SignalDB { get; set; }
        public string ControlName { get; set; }
        public string ControlToolTip { get; set; }
        /// <summary>
        /// 类型1：信号点
        /// 类型2：切换按钮
        /// 类型3：按钮
        /// 类型4：数据写入
        /// </summary>
        public int? ControlType { get; set; }

        /// <summary>
        /// short,byte
        /// </summary>
        public string DataType { get; set; }
    }

}
