using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity
{
    public class wcs_alarm_dic
    {
        public int ID { get; set; }
        public string AlarmInfo { get; set; }
        public string SignalDB { get; set; }

        public int DBLocation { get; set; }
        public string SignalStartDB { get; set; }
        public int ReadLength { get; set; }
        public int DeviceID { get; set; }
    }
}
