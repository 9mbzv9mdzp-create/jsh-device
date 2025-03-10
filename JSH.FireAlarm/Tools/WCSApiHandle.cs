using Helper;
using JSH.FireAlarm.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Policy;
using System.Text;
using System.Threading.Tasks;

namespace JSH.FireAlarm.Tools
{
    public class WCSApiHandle
    {
        public WCSApiHandle(WCSUrlConfig wCSUrlConfig)
        {
            URL = wCSUrlConfig;
        }

        public WCSUrlConfig URL { get; set; }

        private static string WcsAddres => GlobalPara.Config.WCSApiUrl;
        /// <summary>
        /// 检查心跳
        /// </summary>
        /// <returns></returns>
        public Response CheckHeart()
        {
            try
            {
                return Task.Run(() => HttpHelper.Get<Response>(WcsAddres + URL.CheckConnection)).Result;
            }
            catch (Exception ex)
            {
                return new Response()
                {
                    IsSuccess = false,
                    Message = ex.Message,
                };
            } 
        }
        /// <summary>
        ///获取所有设备
        /// </summary>
        /// <returns></returns>
        public Response<List<wcsEquipmentConfig>> GetEquipments()
        {
            try
            { 
                return Task.Run(()=> HttpHelper.Get<Response<List<wcsEquipmentConfig>>>(WcsAddres + URL.GetEquipments)).Result;
            }
            catch (Exception ex)
            {
                return new Response<List<wcsEquipmentConfig>>()
                {
                    IsSuccess = false,
                    Message = ex.Message,
                };
            }
        }
    }
    #region Entity
    public class wcsEquipmentConfig
    { 
        public int EquipmentId { get; set; }
        public string EquipmentName { get; set; } = "未命名设备";
        /// <summary>
        /// 设备类型,不同的设备类型，使用不同的逻辑处理，显示等。 
        /// <para>none 禁用</para>
        /// <para>belt 物流线</para>
        /// <para>rgv 调度小车</para> 
        /// </summary> 
        public string EquipmentType { get; set; } = "None";

        /// <summary>
        /// 启用:1/禁用:0
        /// </summary>
        public bool Enable { get; set; }

        /// <summary>
        /// 区域编号
        /// </summary>
        public string UniqueCoding { get; set; } = "1";


        public bool OfflineMode { get; set; }


        /// <summary>
        /// 运行间隔（毫秒）
        /// </summary>
        public int Interval { get; set; } = 1000;

        /// <summary>
        /// 基础依赖配置，Json字符串,
        /// </summary>
        public string BaseConfig { get; set; } = "null";

        public override string ToString()
        {
            return $"设备编号[{EquipmentId}]设备名称[{EquipmentName}]类型[{EquipmentType}][{(Enable ? "启用" : "禁用")}]运行间隔[{Interval}]";
        }

    }
    #endregion


    public class Response
    {
        public bool IsSuccess { get; set; }

        public string Message { get; set; } = string.Empty;

        public int ErrorCode { get; set; }
        public override string ToString()
        {
            return $"{(IsSuccess ? "成功" : "失败")},{Message}";
        }

        public static Response GetException(Exception ex)
            => new Response() { ErrorCode = 9999, Message = ex.Message, IsSuccess = false };
    }

    public class Response<T> : Response
    {
        public T Result { get; set; }

        public override string ToString()
        {
            return $"{base.ToString()}\r{Result?.ToString()}";
        }
    }
}
