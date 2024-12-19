using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class wcsScannerH
    {
        public int Id { get; set; }

        public int ScannerId { get; set; }

        public string ScannerCode { get; set; }
        public DateTime RecordTime { get; set; }
    }
}
