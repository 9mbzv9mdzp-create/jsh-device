
using ApiHandle.Models;
using ApiHandle.MiDataCollectForProcessLotForEachService;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;

namespace ApiHandle
{
    public class CMES
    {


        public string UploadOCVMES(UploadOCVData data)
        {
            Stopwatch stopwatch = new Stopwatch();
            stopwatch.Start();
            MiDataCollectForProcessLotForEachServiceService wsProxy = new MiDataCollectForProcessLotForEachServiceService();
            
            wsProxy.Credentials = new System.Net.NetworkCredential(data.Para.User, data.Para.Pwd);
            wsProxy.PreAuthenticate = true;
            wsProxy.Timeout = 50000;//超时时间，单位是毫秒。
            miDataCollectForProcessLotForEach cmiDataCollectForProcessLotForEach = new miDataCollectForProcessLotForEach();
            dataCollectForProcessLotForEachRequest Request = new dataCollectForProcessLotForEachRequest();
            Request.site = data.Para.Site;// "2001";
            Request.processLot = data.Para.Tray_code;
            Request.operation = data.Para.Operation;

            Request.operationRevision = data.Para.OperationRevision;//"#";
            Request.resource = data.Para.Resource;
            Request.user = data.Para.User;
            Request.activityID = data.Para.ActivityID;// "EAP_WS";

            Request.isDispositionRequired = false;
            Request.isDispositionRequiredSpecified = false;
            Request.modeProcessSfc = ModeProcessSfc.MODE_PASS_SFC_POST_DC;
            Request.sfcArray = GetDataCollectSfcParametricDatas(data.Datas);
            cmiDataCollectForProcessLotForEach.DataCollectForProcessLotForEachRequest = Request;

            var Response = wsProxy.miDataCollectForProcessLotForEach(cmiDataCollectForProcessLotForEach);

            dataCollectResultArrayData[] results = Response.@return.resultArray;
            stopwatch.Stop();
            SaveWMSLog("UploadOCVMES", "1000", JsonConvert.SerializeObject(data), stopwatch.ElapsedMilliseconds, JsonConvert.SerializeObject(Response));
            string sNCCellNames = "";
            int iCount = 0;
            foreach (var result in results)
            {
                if (result.resultCode != 0)
                {
                    sNCCellNames += "NG电芯为:" + result.sfc + ",code：" + result.resultCode + ",errorMessage:" + result.errorMessage + "\r\n";
                    iCount++;
                }
                else
                {
                    sNCCellNames += "OK电芯为:" + result.sfc + ",code：" + result.resultCode + ",errorMessage:" + result.errorMessage + "\r\n";
                  
                }
            }
            if (iCount == results.Length)
            {
                //sNCCellNames += "全部为NG电芯！";
                sNCCellNames += "1";
            }
            else
            {
                sNCCellNames += "0";
            }
            return sNCCellNames;
        }
    
        /// <summary>
        /// 获取整盘电芯数据
        /// </summary>
        /// <param name="datas"></param>
        /// <returns></returns>
        dataCollectSfcParametricData[] GetDataCollectSfcParametricDatas(List<CollectData> datas)
        {
            dataCollectSfcParametricData[] sfc = new dataCollectSfcParametricData[datas.Count];
            for (int i = 0; i < datas.Count; i++)
            {
                sfc[i] = GetData(datas[i]);
            }
            return sfc;
        }

        /// <summary>
        /// 一个类型所有值
        /// </summary>
        /// <returns></returns>
        dataCollectSfcParametricData GetData(CollectData oneCell)
        {
            dataCollectSfcParametricData data = new dataCollectSfcParametricData
            {
                sfc = oneCell.CellCode
            };
            var type = oneCell.GetType();
            int count = type.GetProperties().Length;

            machineIntegrationParametricData[] getMachineDatas = new machineIntegrationParametricData[count];

            var props = type.GetProperties();
            for (int i = 0; i < props.Length; i++)
            {
                var prop = props[i];
                getMachineDatas[i] = GetParametricData(GetDataType(prop), prop.Name, prop.GetValue(oneCell.Data).ToString());
            } 
            data.dcGroup = "*";
            data.dcGroupRevision = "#"; 
            data.parametricDataArray = getMachineDatas;

            return data;
        }
         
        /// <summary>
        /// 单个字段的值
        /// </summary> 
        /// <returns></returns>
        machineIntegrationParametricData GetParametricData(ParameterDataType type, string name, string value) 
        => new machineIntegrationParametricData()
        {
            dataType = type,
            name = name,
            value = value
        };

        ParameterDataType GetDataType(PropertyInfo info)
        {
            if(info.PropertyType == typeof(string))
            {
                return ParameterDataType.TEXT;
            }
            else if(info.PropertyType == typeof(bool)   )
            {
                return ParameterDataType.BOOLEAN;
            }
            else  
            {
                return ParameterDataType.NUMBER;
            }
        }

        #region 日志
        private string _sPath = @"D:\data\device\Mes_SAVE_LOG\";
        private void SaveWMSLog(string sInterfaceMsg, string Cmdid, dynamic data, long stime, dynamic sRtnMsg)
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
