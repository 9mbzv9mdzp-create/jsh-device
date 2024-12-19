using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
   
    public class DeviceState
    {
        /// <summary>
        /// 设备运行时间
        /// </summary>
        public double RunDuration { get; set; }
        /// <summary>
        /// 是否运行
        /// </summary>
        public bool IsRunning { get; set; }
        /// <summary>
        /// PLC是否自动
        /// </summary>
        public bool PlcAuto { get; set; }
        /// <summary>
        /// 当前报警信息
        /// </summary>
        public string[] AlarmInfo { get; set; }
        /// <summary>
        /// PPM
        /// </summary>
        public double PPM { get; set; }
        /// <summary>
        /// 实时日志地址（WebSocket）
        /// </summary>
        public string LogServiceAddress { get; set; }

        public DateTime UploadTime { get; set; }

    }
}
