using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_alarm_h
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; } 
        public int DeviceID { get; set; } 
        public int AlarmID { get; set; }
        public string AlarmInfo { get; set; }
        public string  SignalDB { get; set; }
        public int DBLocation { get;set; }

        public int StartFlag { get; set; }
        public int EndFlag { get; set; }
        public DateTime StartTime { get; set; }
        public DateTime EndTime { get; set; }
    } 
}
