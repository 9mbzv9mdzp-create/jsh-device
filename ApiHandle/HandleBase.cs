
using Helper;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Security.Policy;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Markup;

namespace JSH.Device.ApiHandle
{
    public abstract class HandleBase
    {
        public HandleBase(string handleName)
        {
            if (string.IsNullOrWhiteSpace(handleName))
            {
                handleName = ToString();
            }
            logName = handleName;
        }
        private static string logName;
        public class test 
        {

        }

        protected test HandleApi()
        {
           return AutoSaveLog("https://192.168.11.11","", () =>  HttpHelper.Get<test>("").Result );
        }
 
        protected T AutoSaveLog<T>(string url,object data, Func<T> func) where T : class,new() 
        {
            Stopwatch stopWatch = new Stopwatch();
            stopWatch.Start();

            var result = func?.Invoke();

            stopWatch.Stop();
            SaveApiLog(url, "101", JsonConvert.SerializeObject(data), stopWatch.ElapsedMilliseconds, JsonConvert.SerializeObject(result));
            return result;
        }

        #region 储存日志

        private string _sPath = $@"D:\data\Api_Log\{logName}\";
        protected void SaveApiLog(string sInterfaceMsg, string Cmdid, dynamic data, long stime, dynamic sRtnMsg)
        {
            //调用接口，接口ID，提交数据，耗时，返回信息
            bool blExist = true;
            bool isWrite = false;
            int i = 0;
            string sFileName;
            sInterfaceMsg = sInterfaceMsg.Split('/').Last();
            if (!System.IO.Directory.Exists(_sPath + sInterfaceMsg + "\\"))
                System.IO.Directory.CreateDirectory(_sPath + sInterfaceMsg + "\\");

            if (!System.IO.File.Exists(_sPath + sInterfaceMsg + "\\" + DateTime.Now.ToString("yyyyMMdd") + ".txt"))
            {
                blExist = false;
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
                            if (extension == ".csv")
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
            do
            {

                try
                {
                    if (i == 0)
                    {
                        sFileName = _sPath + sInterfaceMsg + "\\" + DateTime.Now.ToString("yyyyMMdd") + ".txt";
                    }
                    else
                    {
                        sFileName = _sPath + sInterfaceMsg + "\\" + DateTime.Now.ToString("yyyyMMddHH(" + i + ")") + ".txt";
                    }

                    System.IO.FileStream fs = new System.IO.FileStream(sFileName, System.IO.FileMode.Append, System.IO.FileAccess.Write, System.IO.FileShare.ReadWrite);
                    System.IO.StreamWriter sw = new System.IO.StreamWriter(fs, Encoding.Default);
                    sw.AutoFlush = true;


                    if (!blExist)
                        sw.WriteLine("接口ID,调用时间,调用时长,写入数据,返回信息");
                    string sWrMsg = Cmdid + "," + DateTime.Now.ToString() + "," + stime.ToString() + "," + data + "," + sRtnMsg;
                    sw.WriteLine(sWrMsg);
                    sw.Close();
                    sw.Dispose();
                    isWrite = true;
                }
                catch (Exception ex)
                {
                    //_sMsg = ex.Message + "|正在保存至新日志文件..";
                    isWrite = false;
                    i++;
                }
            } while (!isWrite);
        }
        #endregion
    }
}
