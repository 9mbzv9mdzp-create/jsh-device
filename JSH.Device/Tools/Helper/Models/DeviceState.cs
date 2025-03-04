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
        /// PLC状态
        /// 0.无连接
        /// 1.自动
        /// 2.待机
        /// 3.停止
        /// 4.手动
        /// </summary>
        public int PlcStatus { get; set; }
        /// <summary>
        /// 当前报警信息
        /// </summary>
        public string[] AlarmInfos { get; set; }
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
