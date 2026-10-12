using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_alarm_dic
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public string AlarmInfo { get; set; }
        public string SignalDB { get; set; } 
        public int DeviceID { get; set; }
    }
}
