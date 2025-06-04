using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity
{
    public class fast_ocv_master
    {
        public int ID { get; set; }
        public int ChannelNo { get; set; }
        public float NormValue { get; set; }
        public float TestValue { get; set; }
        public float ErrorSet { get; set; }
        public float AllowErrorSet { get; set; }
        public string Result { get; set; }
        public DateTime TestTime { get; set; }
        public float OffSet { get; set; }
    }
    public class fast_ocv_master_h:fast_ocv_master
    {
    }
}
