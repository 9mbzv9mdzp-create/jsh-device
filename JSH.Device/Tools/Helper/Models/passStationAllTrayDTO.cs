using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class passStationAllTrayDTO
    {
        public string trayCode { get; set; }

        public int operation { get; set; }
        public string operationCode { get; set; }

        public List<BatteryResultItem> result { get; set; }

    }


    public class BatteryResultItem
    {

        public string batteryCode { get; set; }

        public int result { get; set; }
        public ocvdata data { get; set; }

    }
    public class ocvdata
    {
        public float Voltage { get; set; }

        public float Resistance { get; set; }
        public DateTime TestTime { get; set; }

        public float Temperature { get; set; }
        public float KValue { get; set; }

    }
}
