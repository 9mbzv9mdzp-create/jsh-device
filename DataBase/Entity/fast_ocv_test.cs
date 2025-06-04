using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity
{
    public class fast_ocv_test
    {
        public int ID { get; set; }
        public string TrayCode { get; set; }
        public string BatteryCode { get; set; }
        public int ChannelNo { get; set; }
        public float Voltage { get; set; }
        public float PositivePoleV { get; set; }
        public float NegativePoleV { get; set; }
        public float Resistance { get; set; }
        public float EnvTemperature { get; set; }
        public float CellTemperature { get; set; }
        public DateTime TestTime { get; set; }
        public string Result { get; set; }
    }
    public class fast_ocv_test_h: fast_ocv_test
    {
    }
}
