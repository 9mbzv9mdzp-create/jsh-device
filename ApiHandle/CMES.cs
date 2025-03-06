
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
using System.Net;
using DataBase.Entity;

namespace ApiHandle
{
    public class CMES
    {
        public CMES()
        {

        }
        public CMES( Func<List<sys_mes_config_table>> getMesConfigs)
        { 

        }
        private Func<List<sys_mes_config_table>> GetMesConfigs;
        ConfigParam cfparam = new ConfigParam();
/*
        public bool MasterUpload(string masterName, float[] masterList, string sCellFlag, out string sErrMsg)
        {
            int iRtn = 99;
            long ts = -1;
            StringBuilder sSaveMsg = new StringBuilder();
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            List<DataCollectForResourceFAIService.machineIntegrationParametricData>
            DataList = new List<DataCollectForResourceFAIService.machineIntegrationParametricData>();
            stopWatch.Start();
            try
            {
                //getCurrentTypeFlagParam();
                string interfaceName = GetInterfaceNameByStandbyAsName(masterName, out sErrMsg);
                if (!string.IsNullOrEmpty(interfaceName))
                {
                    param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                    if (param.Keys.Count == 0)
                    {
                        sErrMsg = "接口参数未设置！";
                        //return ResultOption.参数设置异常;
                    }
                }
                else
                {
                    sErrMsg = "未找到" + masterName + "的首件上传配置接口名！";
                    //return ResultOption.接口返回失败;
                }
            }
            catch (Exception ex)
            {
                sErrMsg = ex.Message;
            }
            if (masterList != null && masterList.Count() > 0)// == "True")
            {
                for (int n = 0; n < 2; n++)
                {
                    DataCollectForResourceFAIService.machineIntegrationParametricData masterData = new DataCollectForResourceFAIService.machineIntegrationParametricData();
                    masterData.name = "NZCSZ1-" + (n + 1);//param[getVarName(p => cfparam.MasterName + (n + 1))];// param.OcvParamName;
                    masterData.value = masterList[n].ToString();
                    masterData.dataType = DataCollectForResourceFAIService.ParameterDataType.NUMBER;//.OcvParamType);
                    sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", masterData.name, masterData.value, masterData.dataType.ToString());
                    DataList.Add(masterData);
                }
                DataCollectForResourceFAIService.machineIntegrationParametricData resultData = new DataCollectForResourceFAIService.machineIntegrationParametricData();
                resultData.name = param[GetVarName(p => cfparam.MasterResult)];// param.OcvParamName;
                resultData.value = "True";
                resultData.dataType = DataCollectForResourceFAIService.ParameterDataType.BOOLEAN;//.OcvParamType);
                sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", resultData.name, resultData.value, resultData.dataType.ToString());
                DataList.Add(resultData);
            }

            DataCollectForResourceFAIService.DataCollectForResourceFAIServiceService wsProxy = new DataCollectForResourceFAIService.DataCollectForResourceFAIServiceService();
            try
            {
                NetworkCredential verifiedLogon = new NetworkCredential(param[GetVarName(p => cfparam.user)], param[GetVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);
                wsProxy.Timeout = int.Parse(param[GetVarName(p => cfparam.timeout)]);// 50000;// 50000;//超时时间，单位是毫秒。
                wsProxy.Credentials = verifiedLogon;      //验证信息
                wsProxy.PreAuthenticate = true;
                wsProxy.Url = param[GetVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);
                DataCollectForResourceFAIService.dataCollectForResourceFAIRequest Request = new DataCollectForResourceFAIService.dataCollectForResourceFAIRequest();


                Request.site = param[GetVarName(p => cfparam.site)];// "2001";
                Request.operation = param[GetVarName(p => cfparam.operation)];
                Request.operationRevision = param[GetVarName(p => cfparam.operationRevision)];//"#";
                Request.resource = param[GetVarName(p => cfparam.resource)];
                Request.user = param[GetVarName(p => cfparam.user)];
                Request.dcMode = param[GetVarName(p => cfparam.DcMode)];
                Request.dcGroup = param[GetVarName(p => cfparam.dcGroup)];
                Request.dcGroupRevision = param[GetVarName(p => cfparam.dcGroupRevision)];
                Request.dcGroupSequence = param[GetVarName(p => cfparam.DcGroupSequence)];
                Request.material = param[GetVarName(p => cfparam.Material)];
                Request.materialRevision = param[GetVarName(p => cfparam.MaterialRevision)];
                Request.sfc = param[GetVarName(p => cfparam.Sfc)];
                Request.parametricDataArray = DataList.ToArray();
                stopWatch.Start();
                DataCollectForResourceFAIService.dataCollectForResourceFAI wq = new DataCollectForResourceFAIService.dataCollectForResourceFAI();
                wq.resourceRequest = Request;
                var Response = wsProxy.dataCollectForResourceFAI(wq);
                iRtn = Response.@return.code;
                sErrMsg = Response.@return.message;
                ts = stopWatch.ElapsedMilliseconds;
                stopWatch.Stop();
                sSaveMsg.AppendFormat("<site:{0};operation:{1};operationRevision:{2};dcMode:{3};resource:{4};dcGroup:{5};dcGroupRevision:{6};dcGroupSequence:{7};material:{8};materialRevision:{9}>",
                                        Request.site, Request.operation, Request.operationRevision, Request.dcMode, Request.resource, Request.dcGroup, Request.dcGroupRevision, Request.dcGroupSequence, Request.material, Request.materialRevision);
            }
            catch (Exception ex)
            {
                iRtn = 102;
                sErrMsg = ex.Message;
            }
            finally
            {
                wsProxy.Dispose();
            }

            saveLog.saveMesLog("dataCollectForResourceFAI", "Master", ts, sSaveMsg.ToString(), iRtn.ToString(), sErrMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                             iRtn == 99 ? ResultOption.参数设置异常 :
                             iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;

        }*/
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
        private static string GetVarName(System.Linq.Expressions.Expression<Func<string, string>> exp)
        {
            return ((System.Linq.Expressions.MemberExpression)exp.Body).Member.Name;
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


    public struct ConfigParam
    {
        public string site;
        public string resource;
        public string operation;
        public string operationRevision;
        public string user;
        public string psw;
        public string timeout;
        public string activityID;
        public string isDispositionRequired;
        public string isDispositionRequiredSpecified;
        public string dcGroup;
        public string dcGroupRevision;
        public string url;
        public string modeProcessSfc;
        public string sLa;
        public string OcvParamName;
        public string OcvParamType;
        public string ResiParamName;
        public string ResiParamType;
        public string TemperatureParamName;
        public string TemperatureParamType;
        public string ChannelParamName;
        public string ChannelParamType;
        public string shellvoltageName;
        public string shellvoltageType;


        //Master首件参数
        public string DcMode;
        public string DcGroupSequence;
        public string MasterName;
        public string MasterName2;
        public string MasterResult;
        //public string parametricDatas;
        public string Material;
        public string MaterialRevision;
        public string Sfc;
        public string DataType;

        public string standbyStationName;
        public string standbyStationType;
        public string standbyStationValue;
        public string standbyTrayNoName;
        public string standbyTrayNoType;
        public string standbyStartTimeName;
        public string standbyStartTimeType;
        public string standbyEndTimeName;
        public string standbyEndTimeType;
        public string standbySpanTimeName;
        public string standbySpanTimeType;

        public string selStandbySpantime;
        public string selStandbyEndTime;
        public string selStandbyStartime;
        public string selStandbyTrayNo;
        public string selStandbykuWeiHao;
        public string selOcvParam;
        public string selResiParam;
        public string selTemperatureParam;
        public string selOcvAParam;
        public string selChannelParam;
    }
}
