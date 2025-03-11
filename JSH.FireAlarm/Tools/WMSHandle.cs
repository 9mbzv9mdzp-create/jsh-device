using Communication;
using Helper;
using JSH.FireAlarm.Configs;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Security.Policy;
using System.Text;
using System.Threading.Tasks;
using Utility;

namespace JSH.FireAlarm.Tools
{
    public class WMSHandle
    {
        public WMSHandle(WMSUrlConfig config)
        {
            URL = config;
        }
        public WMSUrlConfig URL { get; }

        private static string WmsAddres => GlobalPara.Config.WMSApiUrl;
        public string FireSoftName { get; set; }

        /// <summary>
        /// 检查心跳
        /// cmdid = 101
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse GetWmsSysTime( )
        {
            try
            {
                //Stopwatch stopWatch = new Stopwatch();
                //stopWatch.Start();
                //data.CmdId =101;
                var result = HttpHelper.Get<ApiResponse>(WmsAddres + URL.GetWmsSysTime ).Result;
                //stopWatch.Stop();
                //SaveWMSLog(url.CheckHeartURL,"101",JsonConvert.SerializeObject(data),stopWatch.ElapsedMilliseconds,JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {
                return GetException(WmsAddres + URL.GetWmsSysTime, ex);
            }
        }
        /// <summary>
        /// 获取库位（烟雾）火警
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse<List<FireAlarmData>> GetSmokeAlarmSL(RequestBase data)
        {
            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = Task.Run(()=> HttpHelper.Post<ApiResponse<List<FireAlarmData>>, RequestBase>(WmsAddres + URL.GetSmokeAlarmSL, data)).Result;
                stopWatch.Stop();
                SaveWMSLog(URL.GetSmokeAlarmSL, "1000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {
                return GetException<List<FireAlarmData>>(WmsAddres + URL.GetSmokeAlarmSL + JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }
        /// <summary>
        /// 登录系统
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public ApiResponse<LoginResult> Login(LoginData data)
        {
            try
            {
                Stopwatch stopWatch = new Stopwatch();
                stopWatch.Start();
                var result = Task.Run(() => HttpHelper.Post<ApiResponse<LoginResult>, LoginData> (WmsAddres + URL.LoginURL, data)).Result;
                stopWatch.Stop();
                SaveWMSLog(URL.LoginURL, "1000", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
                return result;
            }
            catch (Exception ex)
            {
                return GetException<LoginResult>(WmsAddres + URL.LoginURL + JsonConvert.SerializeObject(data, Formatting.Indented), ex);
            }
        }

        private void SaveWMSLog(string sInterfaceMsg, string Cmdid, dynamic data, long stime, dynamic sRtnMsg)
        {
            //调用接口，接口ID，提交数据，耗时，返回信息
            //bool blExist = true; 

            string sFileName;
            string rwaURL = sInterfaceMsg;
            sInterfaceMsg = sInterfaceMsg.Split('/').Last();
            string _sPath = $"D:/data/wcs/fire/WMS_SAVE_LOG/{sInterfaceMsg}/{FireSoftName}/{DateTime.Now.Year}年/{DateTime.Now.Month}月/{FireSoftName}.{DateTime.Now:yyyyMMdd}.txt";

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
                    var Files = Directory.GetFiles(_sPath + sInterfaceMsg).Select(o => new { LastWriteTime = Directory.GetLastWriteTime(o), Url = o }).ToList();
                    var SevenDaysFiles = Files.Where(d => d.LastWriteTime < DateTime.Now.AddDays(-90)).ToList();
                    if (SevenDaysFiles.Count > 0)
                    {

                        foreach (var s in SevenDaysFiles)
                        {
                            string extension = Path.GetExtension(s.Url);
                            if (extension == ".txt")
                            {
                                File.Delete(s.Url);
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
        private static ApiResponse GetException(string url, Exception ex)
        {
            return new ApiResponse()
            {
                code = ErrorCode.SYSTEM_ERROR,
                msg = ex.GetExceptionString(url),

            };
        }
        private static ApiResponse<T> GetException<T>(string url, Exception ex) where T : class, new()
        {
            return new ApiResponse<T>()
            {
                code = ErrorCode.SYSTEM_ERROR,
                msg = ex.GetExceptionString(url),
                data = null,
            };
        }
    }
    #region Entity
    public class LoginResult
    {
        public bool inSuccession { get; set; }
        public string token { get; set; }

    }
 
    public class RequestBase
    {
        public int EID { get; set; }
        /// <summary>
        /// 区域
        /// </summary>
        public string UniqueCoding { get; set; }
    }

    public class FireAlarmData
    {
        /// <summary>
        /// 库位编码
        /// </summary>
        public string SLCode { get; set; }
        /// <summary>
        /// 托盘编码
        /// </summary>
        public string STCode { get; set; }
    }

    public class LoginData
    {
        public string UserName { get; set; }
        public string PassWord { get; set; }
        public string CardNum { get; set; }
    }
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
}
