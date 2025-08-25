using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class fmsMultiCellWithTray
    {
        public string tray_code { get; set; }
        public string CreateName { get; set; }
        public string ModifyName { get; set; }
        public List<CellAndChannel> cellAndChannelList { get; set; }
        public string device_code { get; set; }
        public int operation { get; set; }
        public int Operationby { get; set; }
        

    }

    public class CellAndChannel
    {
        public string batt_code { get; set; }
        public int channel { get; set; }
        public int batt_status { get; set; }
        
    }
    public class fmsCellTestResult
    {
        public string Tray_code { get; set; }
        public string Operation { get; set; }
    }
}
