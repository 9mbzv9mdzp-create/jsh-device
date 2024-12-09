using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools
{
    public class DiskInfo
    {
        public string TotalSpace { get; set; }
        public string UsedSpace { get; set; }
        public string AvailableSpace { get; set; }
        public string DatabaseUsage { get; set; }
    }
    public static class DiskProvider
    {

        public static DiskInfo GetDatabaseUsage(string driveLetter = "D")
        {
            var drive = new DriveInfo(driveLetter);
            var diskInfo = new DiskInfo
            {
                TotalSpace = $"{drive.TotalSize / (1024 * 1024 * 1024)}G",
                AvailableSpace = $"{drive.AvailableFreeSpace / (1024 * 1024 * 1024)}G",
                UsedSpace = $"{(drive.TotalSize - drive.AvailableFreeSpace) / (1024 * 1024 * 1024)}G",
                DatabaseUsage = GlobalPara.BaseDA?.GetDatabaseUsage()
            };
            return diskInfo;
        }
    }
}
