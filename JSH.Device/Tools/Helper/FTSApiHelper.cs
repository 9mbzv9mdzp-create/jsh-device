using Helper;
using JSH.Device.Tools.Helper.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Security.Policy;
using System.Text;
using System.Threading.Tasks;
using Utility;

namespace JSH.Device.Tools.Helper
{
   public class FTSApiHelper
    {
        public string Url { get; private set; }
        public string DeviceName { get;private set; }

        public FTSApiHelper(string url, string deviceName)
        {
            Url = url;
            DeviceName = deviceName;
        }

        /// <summary>
        /// 获取对应库位取放类型和状态
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse<StoreGetputTypeStatusResult> GetDeviceSelectPickPlaceType(UpdateGetputData data)
        {
            string url = $"{Url}/api/Mission/DeviceSelectPickPlaceType";
            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse<StoreGetputTypeStatusResult>, UpdateGetputData>(url, data).Result;
                stopWatch.Stop();
                //SaveWMSLog(url.DeviceSelectPickPlaceType, "000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {

                return GetException<StoreGetputTypeStatusResult>(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }

        /// <summary>
        /// 上传设备取放状态
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse UpdateDeviceReportsDeviceStatus(UpdateDeviceStatusData data)
        {
            string url = $"{Url}/api/Mission/DeviceReportsDeviceStatus";
            try
            { 
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse, UpdateDeviceStatusData>(url, data).Result;
                stopWatch.Stop();
                //SaveWMSLog(url.DeviceReportsDeviceStatus, "000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {

                return GetException(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        /// <summary>
        /// 入库调用这个
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse UpdatePlateOpeningInSL(UpdatePlateOpeningData data)
        {
            string url = $"{Url}/api/Mission/PlateOpeningInSL";

            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse, UpdatePlateOpeningData>(url, data).Result;
                stopWatch.Stop();
                //SaveWMSLog(url.PlateOpeningInSL, "000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {

                return GetException(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        /// <summary>
        /// 出库调用这个
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse UpdateTapeOpeningOutSL(UpdatePlateOpeningData data)
        {
            string url = $"{Url}/api/Mission/PlateOpeningOutSL";
            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse, UpdatePlateOpeningData>(url, data).Result;
                stopWatch.Stop();
                //SaveWMSLog(url.TapeOpeningOutSL, "000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {

                return GetException(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        /// <summary>
        /// 更新对应库位取放请求
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse UpdateGetptuReq(UpdateGetputReqData data)
        {
            string url = $"{Url}/api/PowerSupplyCabinet/UpdateGetPutReq"; 
            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse, UpdateGetputReqData>(url, data).Result;
                stopWatch.Stop();
                //SaveWMSLog(url.UpdateGetPutReq, "0000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {
                return GetException(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        /// <summary>
        /// 更新对应库位取放响应
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse UpdateGetptuAns(UpdateGetputAnsData data)
        {
            string url = $"{Url}/api/PowerSupplyCabinet/UpdateGetPutAns"; 
            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse, UpdateGetputAnsData>(url, data).Result;
                stopWatch.Stop();
                //SaveWMSLog(url.UpdateGetPutAns, "0000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {
                return GetException(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        /// <summary>
        /// 上传设备心跳
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse UpdateDeviceReportsHeartbeat(UpdateDeviceHeartData data)
        {
            string url = $"{Url}/api/Mission/DeviceReportsHeartbeat"; 
            try
            {
                //Stopwatch stopWatch = new Stopwatch();
                //stopWatch.Start();
                var result = HttpHelper.Post<ApiResponse, UpdateDeviceHeartData>(url, data).Result;
                //stopWatch.Stop();
                //SaveWMSLog(url.DeviceReportsHeartbeat, "000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {

                return GetException(url, JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        private ApiResponse GetException(string url, string data, Exception ex)
        {
            SaveWMSLog(url + "_ex", "1000", data, 9999, "null");
            return new ApiResponse()
            {
                code = -1,
                msg = ex.GetExceptionString(url),

            };
        }
        private ApiResponse<T> GetException<T>(string url, string data, Exception ex)
        {
            SaveWMSLog(url + "_ex", "1000", data, 9999, "null");
            return new ApiResponse<T>()
            {
                code = -1,
                msg = ex.GetExceptionString(url),
                data = default(T),
            };
        }

        #region 储存日志

        private void SaveWMSLog(string sInterfaceMsg, string Cmdid, dynamic data, long stime, dynamic sRtnMsg)
        {
            //调用接口，接口ID，提交数据，耗时，返回信息
            //bool blExist = true; 

            string rwaURL = sInterfaceMsg;
            sInterfaceMsg = sInterfaceMsg.Split('/').Last();
            string logRoot = $@"D:/data/device_{DeviceName}/WMS_SAVE_LOG";
            string _sPath = $"{logRoot}/{sInterfaceMsg}/{DateTime.Now.Year}年/{DateTime.Now.Month}月/{DeviceName}.{DateTime.Now:yyyyMMdd}.txt";

            string directory = Path.GetDirectoryName(_sPath);
            if (!Directory.Exists(directory))
            {
                Directory.CreateDirectory(directory);
            }
            if (!File.Exists(_sPath))
            {
                File.Create(_sPath).Close();
                //blExist = false;
            }


            if (DateTime.Now.Hour == 1)//自动删除90天前日志
            {
                try
                {
                    if (Directory.Exists(logRoot))
                    {
                        var files = Directory.GetFiles(
                            logRoot,
                            "*.txt",
                            SearchOption.AllDirectories);

                        foreach (var file in files)
                        {
                            var lastWriteTime = File.GetLastWriteTime(file);
                            if (lastWriteTime < DateTime.Now.AddDays(-90))
                            {
                                File.Delete(file);
                            }
                        }
                    }

                }
                catch (Exception ex)
                {
                    //_sMsg = ex.Message;
                }
            }


            try
            {
                System.IO.FileStream fs = new System.IO.FileStream(_sPath, System.IO.FileMode.Append, System.IO.FileAccess.Write, System.IO.FileShare.ReadWrite);
                System.IO.StreamWriter sw = new System.IO.StreamWriter(fs, Encoding.Default);
                StringBuilder sb = new StringBuilder();

                sb.Append("------------------------");
                sw.AutoFlush = true;

                //if (!blExist)
                //    sw.WriteLine("接口ID,调用时间,调用时长,写入数据,返回信息");
                //string sWrMsg = Cmdid + "," + DateTime.Now.ToString() + "," + stime.ToString() + "," + data + "," + sRtnMsg;

                sb.AppendLine();
                sb.Append("接口地址:");
                sb.Append(rwaURL);

                sb.AppendLine();
                sb.Append("调用时间:");
                sb.Append(DateTime.Now.ToString());

                sb.AppendLine();
                sb.Append("调用时长:");
                sb.Append(stime);

                sb.AppendLine();
                sb.Append("写入数据:");
                sb.Append(data);

                sb.AppendLine();
                sb.Append("返回信息:");
                sb.Append(sRtnMsg);

                sb.AppendLine();
                sb.Append("------------------------");
                sb.AppendLine();

                sw.WriteLine(sb);
                sw.Close();
                sw.Dispose();
            }
            catch (Exception ex)
            {
            }

        }
        #endregion
    }
}
