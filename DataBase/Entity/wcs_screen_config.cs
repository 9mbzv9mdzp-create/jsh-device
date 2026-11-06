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
        /// <summary>
        /// 数据块地址
        /// </summary>
        public string SignalDB { get; set; }
        /// <summary>
        /// 控件名称
        /// </summary>
        public string ControlName { get; set; }
        /// <summary>
        /// 控件功能描述
        /// </summary>
        public string ControlToolTip { get; set; }
        /// <summary>
        /// 类型1：信号点
        /// 类型2：切换按钮
        /// 类型3：按钮
        /// 类型4：数据写入
        /// </summary>
        public int? ControlType { get; set; }

        /// <summary>
        /// 数据类型 short,byte,float,bool
        /// </summary>
        public string DataType { get; set; }
    }

}
