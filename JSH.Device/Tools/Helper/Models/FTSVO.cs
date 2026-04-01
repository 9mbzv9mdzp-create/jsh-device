using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    #region 基础响应
    public class ApiResponse
    {
        private bool success;

        public bool Success => code == 200;
        /// <summary>
        /// 200是成功 其他为失败
        /// </summary>
        public int code { get; set; }
        public string msg { get; set; } = string.Empty;
        public override string ToString()
        {
            return $"{(Success ? "成功" : "失败")},{msg}";
        }
    }

    public class ApiResponse<T> : ApiResponse
    {
        public T data { get; set; }

        public override string ToString()
        {
            return $"{base.ToString()}\r{data?.ToString()}";
        }
    }
    #endregion
    public class UpdateGetputData
    {
        public string UniqueCoding { get; set; }
        /// <summary>
        /// 设备编号
        /// </summary>
        public int EID { get; set; }
        public string SLCode { get; set; } 
    }
    public class StoreGetputTypeStatusResult
    {
        public string SLCode { get; set; }
        /// <summary>
        /// 库位的取放类型
        /// </summary>
        public int STATID { get; set; }
        /// <summary>
        /// 库位状态 1=取，2=放，3=工作中
        /// </summary>
        public int StoreStatus { get; set; }
        /// <summary>
        /// 取放盘请求(0：无请求 1：请求取 2：请求放 11：取盘中 12：放盘中 21：取盘完成 22：放盘完成)
        /// </summary>
        public int GetPutReq { get; set; }
        /// <summary>
        /// 取放盘回应(0：无回应 1：允许取 2：允许放)
        /// </summary>
        public int GetPutAns { get; set; } 
        /// <summary>
        /// 请求时间
        /// </summary>
        public DateTime ReqTime { get; set; }
        /// <summary>
        /// 响应时间
        /// </summary>
        public DateTime AnsTime { get; set; }
    }

    public class UpdateDeviceStatusData
    {
        /// <summary>
        /// 区域编码
        /// </summary>
        public string UniqueCoding { get; set; }
        /// <summary>
        /// 设备名称
        /// 存在格式 EID.WorkId
        /// 例子： 34.1010
        /// </summary>
        public string EquipmentName { get; set; }
        /// <summary>
        /// 库位编号
        /// </summary>
        public string SLCode { get; set; }
        /// <summary>
        /// 	工作状态[1:可取/2:可放/ 3:工作中]
        /// </summary>
        public int StoreStatus { get; set; }
    }

    public class UpdateGetputReqData
    {
        public string UniqueCoding { get; set; }
        public string SLCode { get; set; }
        public int GetPutReq { get; set; }

    }

    public class UpdateGetputAnsData
    {
        public string UniqueCoding { get; set; }
        public string SLCode { get; set; }
        public int GetPutAns { get; set; }

    }

    public class UpdateDeviceHeartData
    {
        public string UniqueCoding { get; set; }
        public string EquipmentName { get; set; }
    }

    public class UpdatePlateOpeningData
    {
        public string UniqueCoding { get; set; }
        public int EID { get; set; }
        public string TrayCode { get; set; }//    托盘		 
        public string SLCode { get; set; }//  库位号		 	
        public int TrayStatus { get; set; }
    }
}
