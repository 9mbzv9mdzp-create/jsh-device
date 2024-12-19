using DataBase.Entity;
using JSH.Device.Tools.Helper.Models;
using System;
using System.Collections.Generic;
using System.Threading.Tasks;

namespace Helper
{
    public class WCSApiHelper
    {
        public string URL { get; set; }
        public WCSApiHelper(string url)
        { 
            URL = url;
        }
        private static async Task<Result> Get<Result>(string urlAll) where Result : Response, new()
        {
            try
            {
                return await HttpHelper.Get<Result>(urlAll );
            }
            catch (Exception ex)
            {
                var def = Activator.CreateInstance<Result>();
                def.IsSuccess = false;
                def.ErrorCode = 9999;
                def.Message = ex.Message;
                return def;
            }
        }
         
        private static async Task<Result> Post<Result, Body>(string urlAll, Body body) where Body : class, new() where Result : Response, new()
        {
            try
            {
                return await HttpHelper.Post<Result,Body>(urlAll,  body);
            }
            catch (Exception ex)
            {
                var def = Activator.CreateInstance<Result>();
                def.IsSuccess = false;
                def.ErrorCode = 9999;
                def.Message = ex.Message;
                return def;
            } 
        }
        /// <summary>
        /// 检查心跳(静态)
        /// </summary>
        /// <returns></returns>
        public static  Response CheckHeart( string url)
        {
            return Task.Run(() => Get<Response>(url + "api/Heart/Check")).Result;
        }

        /// <summary>
        /// 检查心跳
        /// </summary>
        /// <returns></returns>
        public Response CheckHeart()
        {
            return Task.Run(() => Get<Response>(URL + "api/Heart/Check")).Result;
        }

        /// <summary>
        /// 获取所有配置
        /// </summary>
        /// <returns></returns>
        public Response<List<wcsDeviceConfigDetail>> GetDeviceDetailConfigs()
        {
            return Task.Run(() => Get<Response<List<wcsDeviceConfigDetail>>>(URL + "api/EquipmentConfig/GetDeviceDetailConfigs")).Result;
        }

        /// <summary>
        /// 上传扫码记录
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public Response UploadScanHistory(wcsScannerH data)
        {
            return Task.Run(() => Post<Response, wcsScannerH>(URL + "/api/DeviceState/UploadScanHistory", data)).Result;
        }
        /// <summary>
        /// 上传设备信息
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public Response UploadUploadDeviceInfo(DeviceInfo data)
        {
            return Task.Run(() => Post<Response, DeviceInfo>(URL + "/api/DeviceState/UploadDeviceInfo", data)).Result;
        }

        /// <summary>
        /// 上传设备信息
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public Response UploadUploadDeviceAlarm(wcs_alarm_h data)
        {
            return Task.Run(() => Post<Response, wcs_alarm_h>(URL + "/api/DeviceState/UploadDeviceAlarm", data)).Result;
        }
    }
}
