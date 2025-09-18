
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
using System.Data;
using ApiHandle.CellTestIntegrationService;
using ParameterDataType = ApiHandle.MiDataCollectForProcessLotForEachService.ParameterDataType;
using machineIntegrationParametricData = ApiHandle.MiDataCollectForProcessLotForEachService.machineIntegrationParametricData;
using dataCollectResultArrayDataOcv = ApiHandle.MiDataCollectForProcessLotForEachService.dataCollectResultArrayData;
using ApiHandle.CtiGetCurrentProcessLotResultService;
using ApiHandle.KmedianService;
using ApiHandle.MiBindSFCintoTrayService;
using ApiHandle.MiCheckProcessLotService;
using ApiHandle.MiCheckSFCStatusExService;
using System.Web.UI.WebControls;
using static System.Runtime.CompilerServices.RuntimeHelpers;

namespace ApiHandle
{
    public class CMES
    {
        private readonly SaveMesLog saveLog = new SaveMesLog();
        public CMES()
        {

        }
        public CMES( Func<List<sys_mes_config_table>> getMesConfigs)
        {
            GetMesConfigs = getMesConfigs;
        }
        private Func<List<sys_mes_config_table>> GetMesConfigs;
        //ConfigParam cfparam = new ConfigParam();
        public ConfigParam cfparam = new ConfigParam();


        /// <summary>
        /// mes首件上传
        /// </summary>
        /// <param name="interfaceName"></param>
        /// <param name="masterList"></param>
        /// <param name="sCellFlag">默认值</param>
        /// <param name="sErrMsg"></param>
        /// <returns></returns>
        public ResultOption MasterUpload1(string interfaceName, float[] masterList, out string sErrMsg, string sCellFlag = "001CB6H000000")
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
                    sErrMsg = "未找到" + interfaceName + "的首件上传配置接口名！"; 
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
                resultData.name = param[getVarName(p => cfparam.MasterResult)];// param.OcvParamName;
                resultData.value = "True";
                resultData.dataType = DataCollectForResourceFAIService.ParameterDataType.BOOLEAN;//.OcvParamType);
                sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", resultData.name, resultData.value, resultData.dataType.ToString());
                DataList.Add(resultData);
            }

            DataCollectForResourceFAIService.DataCollectForResourceFAIServiceService wsProxy = new DataCollectForResourceFAIService.DataCollectForResourceFAIServiceService();
            try
            {
                NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);
                wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;// 50000;//超时时间，单位是毫秒。
                wsProxy.Credentials = verifiedLogon;      //验证信息
                wsProxy.PreAuthenticate = true;
                wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);
                DataCollectForResourceFAIService.dataCollectForResourceFAIRequest Request = new DataCollectForResourceFAIService.dataCollectForResourceFAIRequest();


                Request.site = param[getVarName(p => cfparam.site)];// "2001";
                Request.operation = param[getVarName(p => cfparam.operation)];
                Request.operationRevision = param[getVarName(p => cfparam.operationRevision)];//"#";
                Request.resource = param[getVarName(p => cfparam.resource)];
                Request.user = param[getVarName(p => cfparam.user)];
                Request.dcMode = param[getVarName(p => cfparam.DcMode)];
                Request.dcGroup = param[getVarName(p => cfparam.dcGroup)];
                Request.dcGroupRevision = param[getVarName(p => cfparam.dcGroupRevision)];
                Request.dcGroupSequence = param[getVarName(p => cfparam.DcGroupSequence)];
                Request.material = param[getVarName(p => cfparam.Material)];
                Request.materialRevision = param[getVarName(p => cfparam.MaterialRevision)];
                Request.sfc = param[getVarName(p => cfparam.Sfc)];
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

        }

        public ResultOption MasterUpload(string interfaceName, float[] masterList, out string sErrMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = -1;
            StringBuilder sSaveMsg = new StringBuilder();
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            List<DataCollectForResourceInspectTaskService.machineIntegrationParametricData>
            DataList = new List<DataCollectForResourceInspectTaskService.machineIntegrationParametricData>();
            stopWatch.Start();
            try
            {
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
                    sErrMsg = "未找到" + interfaceName + "的首件上传配置接口名！";
                }
            }
            catch (Exception ex)
            {
                sErrMsg = ex.Message;
            }
            if (masterList != null && masterList.Count() > 0)// == "True")
            {
                //for (int n = 0; n < masterList.Count(); n++)
                //{
                //    DataCollectForResourceInspectTaskService.machineIntegrationParametricData masterData = new DataCollectForResourceInspectTaskService.machineIntegrationParametricData();
                //    masterData.name = "MASTER_CALIBRATION";//param[getVarName(p => cfparam.MasterName + (n + 1))];// param.OcvParamName;
                //    masterData.value = masterList[n].ToString();
                //    masterData.dataType = DataCollectForResourceInspectTaskService.ParameterDataType.NUMBER;//.OcvParamType);
                //    //sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", masterData.name, masterData.value, masterData.dataType.ToString());
                //    DataList.Add(masterData);
                //}
                DataCollectForResourceInspectTaskService.machineIntegrationParametricData resultData = new DataCollectForResourceInspectTaskService.machineIntegrationParametricData();
                resultData.name = "MASTER_CALIBRATION";// param[getVarName(p => cfparam.MasterResult)];// param.OcvParamName;
                resultData.value = "True";
                resultData.dataType = DataCollectForResourceInspectTaskService.ParameterDataType.BOOLEAN;//.OcvParamType);
                //sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", resultData.name, resultData.value, resultData.dataType.ToString());
                DataList.Add(resultData);
            }

            DataCollectForResourceInspectTaskService.DataCollectForResourceInspectTaskServiceService wsProxy = new DataCollectForResourceInspectTaskService.DataCollectForResourceInspectTaskServiceService();
            try
            {
                NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);
                wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;// 50000;//超时时间，单位是毫秒。
                wsProxy.Credentials = verifiedLogon;      //验证信息
                wsProxy.PreAuthenticate = true;
                wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);

                DataCollectForResourceInspectTaskService.dataCollectForResourceInspectTaskRequest Request = new DataCollectForResourceInspectTaskService.dataCollectForResourceInspectTaskRequest();

                Request.site = param[getVarName(p => cfparam.site)];// "2001";
                Request.user = param[getVarName(p => cfparam.user)];

                Request.dcMode = param[getVarName(p => cfparam.DcMode)];
                Request.executeMode = param[getVarName(p => cfparam.executeMode)]; ;
                Request.resource = param[getVarName(p => cfparam.resource)];
                Request.operation = param[getVarName(p => cfparam.operation)];
                Request.operationRevision = param[getVarName(p => cfparam.operationRevision)];//"#";
                Request.dcGroup = param[getVarName(p => cfparam.dcGroup)];
                Request.dcGroupRevision = param[getVarName(p => cfparam.dcGroupRevision)];
                Request.dcSequence = param[getVarName(p => cfparam.DcGroupSequence)];
                Request.parametricDataArray = DataList.ToArray();

                DataCollectForResourceInspectTaskService.dataCollectForResourceInspectTask wq = new DataCollectForResourceInspectTaskService.dataCollectForResourceInspectTask();
                wq.DataCollectForResourceInspectTaskRequest = Request;
                var Response = wsProxy.dataCollectForResourceInspectTask(wq);
                iRtn = Response.@return.code;
                sErrMsg = Response.@return.message;
                ts = stopWatch.ElapsedMilliseconds;
                stopWatch.Stop();
                sSaveMsg.AppendFormat("<site:{0};dcMode:{1};executeMode:{2};resource:{3};operation:{4};operationRevision:{5};dcGroup:{6};dcGroupRevision:{7};dcSequence:{8};user:{9};parametricDataArray:{10};>",
                                        Request.site, Request.dcMode, Request.executeMode, Request.resource, Request.operation, Request.operationRevision, Request.dcGroup, Request.dcGroupRevision, 
                                        Request.dcSequence,Request.user, stringappend(Request.parametricDataArray));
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

            saveLog.saveMesLog("dataCollectForResourceInspectTask", "Master", ts, sSaveMsg.ToString(), iRtn.ToString(), sErrMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                             iRtn == 99 ? ResultOption.参数设置异常 :
                             iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;

        }

        public string stringappend(DataCollectForResourceInspectTaskService.machineIntegrationParametricData[] asd)
        {
            try
            {
                StringBuilder sSaveMsg = new StringBuilder();
                int i = 1;
                foreach (var item in asd)
                {
                    sSaveMsg.AppendFormat("<第{3}个参数：name:{0};value:{1};dataType:{2};>", item.name, item.value, item.dataType.ToString(), i);
                    i++;
                }
                return sSaveMsg.ToString();
            }
            catch (Exception)
            {
                return "";
            }
        }
        /// <summary>
        /// 
        /// ocv测试数据收集加过站
        /// </summary>
        /// <returns>返回码 0 上传OK -1方法异常 其他上传NG</returns>
        public ResultOption testOCVmiDataCollectForProcessLotForEach(string[] battCode,string tray_code, string interfaceName, out string[] CellResults, out int mescode, out string sErrMsg, out dataCollectResultArrayDataOcv[] results, float[] ocv = null, float[] ir = null, float[] temperature = null, float[] oa = null, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = -1;
            sErrMsg = "";
            CellResults = null;
            mescode = -1;
            int cellCode = -1;
            results = null;
            StringBuilder sSaveMsg = new StringBuilder();
            
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            {
            
                if (tray_code == null || tray_code.Length == 0)
                {
                    sErrMsg = "输入托盘条码不能为空";
                    //return ResultOption.参数设置异常;
                }
                else
                { 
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
                        sErrMsg = "未找到指定测试托盘盘状态" + interfaceName + "的静置收数配置接口名！";
                   
                    } 
                }
            }
            catch (Exception ex)
            {
                sErrMsg = ex.Message;
            }
            string[] cellLists = null;
            int iBatteryCount = 0;
            if (string.IsNullOrEmpty(sErrMsg))
            {
                ResultOption subResult = getCellListByTrayId(tray_code, out cellLists, out iBatteryCount, out cellCode, out sErrMsg);
                if (cellLists == null || (cellLists != null && cellLists.Length == 0))
                {
                    sErrMsg = "获取传入托盘" + tray_code + "获取电芯列表获取失败";
                }

                if (cellCode == 0 && cellLists.Where(x => !string.IsNullOrEmpty(x)).Count() > 0)
                {
                    if (ocv != null && cellLists.Length != ocv.Length)
                    {
                        sErrMsg = "传入托盘" + tray_code + "的电压数据数组长度" + ocv.Length + "与获取的电芯列表长度" + cellLists.Length + "不一致";
                    }
                    if (ir != null && cellLists.Length != ir.Length)
                    {
                        sErrMsg = "传入托盘" + tray_code + "的内阻数据数组长度长度" + ir.Length + "与获取的电芯列表长度" + cellLists.Length + "不一致";
                    }
                    if (temperature != null && cellLists.Length != temperature.Length)
                    {
                        sErrMsg = "传入托盘" + tray_code + "的温度数据数组长度长度" + temperature.Length + "与获取的电芯列表长度" + cellLists.Length + "不一致";
                    }
                    if (oa != null && cellLists.Length != oa.Length)
                    {
                        sErrMsg = "传入托盘" + tray_code + "的壳电压数据数组长度长度" + oa.Length + "与获取的电芯列表长度" + cellLists.Length + "不一致";
                    }
                }
            }
            if (cellCode == 0 && cellLists.Where(x => !string.IsNullOrEmpty(x)).Count() > 0)
            {
               
                dataCollectSfcParametricData[] dcp = new dataCollectSfcParametricData[cellLists.Length];
                for (int n = 0; n < cellLists.Length; n++)
                {
                    if (string.IsNullOrEmpty(cellLists[n]))
                        continue;

                    if (!battCode.Any(x => x.Contains(cellLists[n])))
                    { continue; }
                    dataCollectSfcParametricData getData = new dataCollectSfcParametricData();
                    getData.sfc = cellLists[n];
                    sSaveMsg.AppendFormat("<sfc:{0};", cellLists[n]);
                    List<machineIntegrationParametricData>
                        lstgetMachineDatas = new List<machineIntegrationParametricData>();//[getMachineDatasCount + 1];
                    {
                        #region
                        //int dataIndex = 0;

                        if (ocv != null && param.Keys.Contains(getVarName(p => cfparam.OcvParamName)))// == "True")
                        {
                            machineIntegrationParametricData
                           getMachineOCVData = new machineIntegrationParametricData();

                            getMachineOCVData.name = param[getVarName(p => cfparam.OcvParamName)];// param.OcvParamName;
                            getMachineOCVData.value = ocv[n].ToString();
                            getMachineOCVData.dataType = (ParameterDataType)Enum.Parse(typeof(ParameterDataType), param[getVarName(p => cfparam.OcvParamType)]);//.OcvParamType);
                            sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", getMachineOCVData.name, getMachineOCVData.value, getMachineOCVData.dataType.ToString());

                            lstgetMachineDatas.Add(getMachineOCVData);//[dataIndex] = getMachineOCVData;
                            // dataIndex++;
                        }

                        if (ir != null && param.Keys.Contains(getVarName(p => cfparam.ResiParamName)))// if ( param.selResiParam == "True")
                        {
                            machineIntegrationParametricData
                            getMachineIRData = new machineIntegrationParametricData();
                            getMachineIRData.name = param[getVarName(p => cfparam.ResiParamName)];//param.ResiParamName;
                            getMachineIRData.value = ir[n].ToString();
                            getMachineIRData.dataType = (ParameterDataType)Enum.Parse(typeof(   ParameterDataType), param[getVarName(p => cfparam.ResiParamType)]);// param.ResiParamType);
                            sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", getMachineIRData.name, getMachineIRData.value, getMachineIRData.dataType.ToString());

                            lstgetMachineDatas.Add(getMachineIRData);
                            //  dataIndex++;
                        }


                        if (temperature != null && param.Keys.Contains(getVarName(p => cfparam.TemperatureParamName)))// if (param.selTemperatureParam == "True")
                        {
                            machineIntegrationParametricData
                            temperatureData = new machineIntegrationParametricData();
                            temperatureData.name = param[getVarName(p => cfparam.TemperatureParamName)];//param.TemperatureParamName;
                            temperatureData.value = temperature[n].ToString();
                            temperatureData.dataType = (ParameterDataType)Enum.Parse(typeof(ParameterDataType), param[getVarName(p => cfparam.TemperatureParamType)]);//  param.TemperatureParamType);
                            sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", temperatureData.name, temperatureData.value, temperatureData.dataType.ToString());

                            lstgetMachineDatas.Add(temperatureData);// getMachineDatas[dataIndex] = temperatureData;
                            // dataIndex++;
                        }

                        machineIntegrationParametricData ChannelData = new machineIntegrationParametricData();
                        ChannelData.name = param[getVarName(p => cfparam.ChannelParamName)];//param.ChannelParamName;
                        ChannelData.value = (n + 1).ToString();
                        ChannelData.dataType = (ParameterDataType)Enum.Parse(typeof(ParameterDataType), param[getVarName(p => cfparam.ChannelParamType)]);//param.ChannelParamType);
                        sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", ChannelData.name, ChannelData.value, ChannelData.dataType.ToString());

                        lstgetMachineDatas.Add(ChannelData);// getMachineDatas[dataIndex] = ChannelData;
                        //   dataIndex++;


                        if (oa != null && param.Keys.Contains(getVarName(p => cfparam.shellvoltageName)))//  if (param.selOcvAParam == "True")
                        {
                            machineIntegrationParametricData
                            getMachineOAData = new machineIntegrationParametricData();
                            getMachineOAData.name = param[getVarName(p => cfparam.shellvoltageName)];//param.OcvAParamName;
                            getMachineOAData.value = oa[n].ToString();
                            getMachineOAData.dataType = (ParameterDataType)Enum.Parse(typeof(ParameterDataType), param[getVarName(p => cfparam.shellvoltageType)]);// param.OcvAParamType);
                            sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", getMachineOAData.name, getMachineOAData.value, getMachineOAData.dataType.ToString());

                            lstgetMachineDatas.Add(getMachineOAData);// getMachineDatas[dataIndex] = getMachineOAData;
                            // dataIndex++;
                        }
                        if (tray_code != null && param.Keys.Contains(getVarName(p => cfparam.shellvoltageName)))//  if (param.selOcvAParam == "True")
                        {
                            machineIntegrationParametricData
                            getMachinetray_code = new machineIntegrationParametricData();
                            getMachinetray_code.name = "PROCESSLOT";//param.OcvAParamName;
                            getMachinetray_code.value = tray_code.ToString();
                            //getMachinetray_code.dataType = (ParameterDataType)Enum.Parse(typeof(ParameterDataType), param[getVarName(p => cfparam.shellvoltageType)]);// param.OcvAParamType);
                            getMachinetray_code.dataType = (ParameterDataType)Enum.Parse(typeof(ParameterDataType), ParameterDataType.TEXT.ToString());


                            sSaveMsg.AppendFormat("name:{0};value:{1};dataType:{2};", getMachinetray_code.name, getMachinetray_code.value, getMachinetray_code.dataType.ToString());

                            lstgetMachineDatas.Add(getMachinetray_code);// getMachineDatas[dataIndex] = getMachineOAData;
                                                                        // dataIndex++;
                        }


                        #endregion
                    }

                    getData.dcGroup = param[getVarName(p => cfparam.dcGroup)];//"*";
                    getData.dcGroupRevision = param[getVarName(p => cfparam.dcGroupRevision)];// "#";
                    sSaveMsg.AppendFormat("dcGroup:{0};dcGroupRevision:{1}>", getData.dcGroup, getData.dcGroupRevision);
                    getData.parametricDataArray = lstgetMachineDatas.ToArray();// getMachineDatas;
                    dcp[n] = getData;
                }
                MiDataCollectForProcessLotForEachServiceService wsProxy = new MiDataCollectForProcessLotForEachServiceService();
                try
                {
                    NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;// 50000;//超时时间，单位是毫秒。
                    wsProxy.Credentials = verifiedLogon;      //验证信息
                    wsProxy.PreAuthenticate = true; 
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);
                    miDataCollectForProcessLotForEach cmiDataCollectForProcessLotForEach = new miDataCollectForProcessLotForEach();
                    dataCollectForProcessLotForEachRequest Request = new dataCollectForProcessLotForEachRequest();


                    Request.site = param[getVarName(p => cfparam.site)];// "2001";
                    Request.processLot = tray_code;
                    Request.operation = param[getVarName(p => cfparam.operation)];
                    Request.operationRevision = param[getVarName(p => cfparam.operationRevision)];//"#";
                    Request.resource = param[getVarName(p => cfparam.resource)];
                    //Request.resource = 
                    Request.user = param[getVarName(p => cfparam.user)];
                    Request.activityID = param[getVarName(p => cfparam.activityID)];// "EAP_WS";

                    //Request.isDispositionRequired = param.isDispositionRequired == "True";
                    //Request.isDispositionRequiredSpecified = param.isDispositionRequiredSpecified == "True";
                    ModeProcessSfc mode = new ModeProcessSfc();
                    mode = (ModeProcessSfc)Enum.Parse(typeof(ModeProcessSfc), param[getVarName(p => cfparam.modeProcessSfc)]);
                    Request.modeProcessSfc = mode;
                    Request.sfcArray = dcp;
                    stopWatch.Start();
                    cmiDataCollectForProcessLotForEach.DataCollectForProcessLotForEachRequest = Request;
                    miDataCollectForProcessLotForEachResponse Response = wsProxy.miDataCollectForProcessLotForEach(cmiDataCollectForProcessLotForEach);
                    iRtn = Response.@return.code;
                    mescode = iRtn;
                    sErrMsg = Response.@return.message;
                    results = Response.@return.resultArray;
                    ts = stopWatch.ElapsedMilliseconds;
                    stopWatch.Stop();
                    sSaveMsg.AppendFormat("<site:{0};operation:{1};operationRevision:{2};activityID:EAP_WS;modeProcessSfc:{3};resource:{4};resource>",
                                            Request.site, Request.operation, Request.operationRevision, Request.modeProcessSfc, Request.resource);
                    if (results != null && results.Length > 0)
                    {
                        int iCount = 0;
                        StringBuilder sb = new StringBuilder(string.Format("ReturnMsg:{0};NC电芯列表:", sErrMsg));
                        CellResults = new string[results.Length];
                        int iSubCount = 0;
                        foreach (dataCollectResultArrayDataOcv result in results)
                        {
                            if (result.resultCode != 0)
                            {
                                CellResults[iSubCount] = result.sfc + "_" + result.resultCode;
                                sb.AppendFormat("<sfc:{0};code：{1};errorMessage:{2}>", result.sfc, result.resultCode, result.errorMessage);
                                iCount++;
                                iSubCount++;
                            }
                            else
                            {
                                iRtn = result.resultCode;
                                iSubCount++;
                            }
                        }
                        if (iCount == cellLists.Length)
                        {
                            sb.AppendFormat("全部为NC电芯！");
                        }
                        sErrMsg = sb.ToString();
                    }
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
            }

            saveLog.saveMesLog("miDataCollectForProcessLotForEach", tray_code, ts, sSaveMsg.ToString(), iRtn.ToString(), sErrMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                             iRtn == 99 ? ResultOption.参数设置异常 :
                             iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;

        }
        /// <summary>
        /// OCV段调用中位数接口
        /// </summary>
        /// <param name="sProcessLot">托盘或电芯条码</param>
        /// <param name="asName">接口名称</param>
        /// <param name="sMsg">错误信息</param>
        /// <returns></returns>
        public ResultOption MiKmedianServiceCG(string sProcessLot,string interfaceName, out int mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            mescode = -1;
            string sParamMsg = "";
            int iRtn = 99;
            string sErrMsg = "";
            sMsg = "";
            Dictionary<string, string> param = new Dictionary<string, string>();
            try
            {

                if (sProcessLot == null || sProcessLot.Length == 0)
                {
                    sErrMsg = "输入托盘条码不能为空";
                    //return ResultOption.参数设置异常;
                }
                else
                {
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
                        sErrMsg = "未找到指定测试托盘盘状态" + interfaceName + "的静置收数配置接口名！";

                    }
                }
            }
            catch (Exception ex)
            {
                sErrMsg = ex.Message;
            }
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            sMsg = sErrMsg;
            if (string.IsNullOrEmpty(sErrMsg))
            {
                KmedianServiceService wsProxy = new KmedianServiceService();
                try
                {
                    wsProxy.Url = param[getVarName(p => cfparam.url)];
                    wsProxy.Timeout = 50000;//超时时间，单位是毫秒。
                    string user = param[getVarName(p => cfparam.user)];
                    string psw = param[getVarName(p => cfparam.psw)];
                    NetworkCredential verifiedLogon = new NetworkCredential(user, psw);
                    wsProxy.Credentials = verifiedLogon;      //验证信息
                    wsProxy.PreAuthenticate = true;



                    kmedianCollectRequest Request = new kmedianCollectRequest();
                    Request.processLot = sProcessLot;
                    Request.operationRevision = param[getVarName(p => cfparam.operationRevision)]; ;
                    Request.site = param[getVarName(p => cfparam.site)]; ;// "2001";// "2001";
                    Request.modeProcessSfc = param[getVarName(p => cfparam.modeProcessSfc)]; ;
                    Request.operation = param[getVarName(p => cfparam.operation)]; ;
                    Request.resource = param[getVarName(p => cfparam.resource)]; ;
                    Request.dcGroupSequence = param[getVarName(p => cfparam.DcGroupSequence)]; ;
                    // Request.dcGroup = values.Where(a => a.mes_ParamName == "dcGroup").FirstOrDefault().mes_ParamValue;//按需注释与否
                    Request.mode = KmedianService.ModeTrayMatrix.COLUMNFIRST;
                    sParamMsg = string.Format("<processLot:{0}><site:{1}><operation:{2}><operationRevision:{3}><resource:{4}><modeProcessSfc:{5}><dcGroupSequence:{6}><mode:{7}><user:{8}><psw:{9}>",
                    sProcessLot, Request.site, Request.operation, Request.operationRevision, Request.resource, Request.modeProcessSfc, Request.dcGroupSequence, KmedianService.ModeTrayMatrix.COLUMNFIRST, user, psw, param[getVarName(p => cfparam.url)]);

                    kmeCollect cmikmeCollect = new kmeCollect();
                    cmikmeCollect.KmedianCollectRequest = Request;
                    kmedianCollectResponse Response = wsProxy.kmeCollect(cmikmeCollect).@return;
                    iRtn = Response.code;
                    sMsg = Response.message;
                    mescode = iRtn;
                }
                catch (Exception ex)
                {
                    sMsg = ex.Message;
                    iRtn = 102;
                }
                finally
                {
                    wsProxy.Dispose();
                }

            }
            long ts = stopWatch.ElapsedMilliseconds;
            stopWatch.Stop();
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                          iRtn == 99 ? ResultOption.参数设置异常 :
                          iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            saveLog.saveMesLog("miKmedianService", sProcessLot, ts, sParamMsg, iRtn.ToString(), sMsg);
            return rtnResult;
        }
        /// <summary>
        /// 获取电芯条码
        /// </summary>
        /// <param name="trayID">托盘条码</param>
        /// <param name="cellNames">调用成功输出该托盘电芯条码数组</param>
        /// <param name="sMsg"></param>
        /// <returns></returns>
        public ResultOption getCellListByTrayId(string trayID, out string[] cellLists, out int iBatteryCount, out int mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = 0;
            sMsg = "";
            mescode = -1;
            cellLists = null;
            iBatteryCount = 0;
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            {
             
                if (trayID == null || trayID.Length == 0)
                {
                    sMsg = "调用获取托盘电芯条码接口时传入托盘条码异常";
                }
                else
                {
                 
                    if (string.IsNullOrEmpty(sMsg))
                    {
                        string interfaceName = "getCellListByTrayId";
                        param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                        if (param.Keys.Count == 0)
                        {
                            sMsg = "托盘" + trayID + "对应的电芯标志位" + sCellFlag + "调用获取电芯条码时接口参数未设置！";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                sMsg = ex.Message;
            }
            string sParamMsg = "";
            if (string.IsNullOrEmpty(sMsg))
            {
                CellTestIntegrationServiceService wsProxy = new CellTestIntegrationServiceService();
                try
                {
                    NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null); ;
                    stopWatch.Start();
                    wsProxy.Credentials = verifiedLogon;
                    wsProxy.PreAuthenticate = true;
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);

                    getCellListByTrayId getid = new getCellListByTrayId();

                    getid.CellListRequest = new cellListRequest();
                    getid.CellListRequest.site = param[getVarName(p => cfparam.site)];// "2001";
                    getid.CellListRequest.mode = CellTestIntegrationService.ModeTrayMatrix.COLUMNFIRST;
                    getid.CellListRequest.processLot = trayID;
                    sParamMsg = string.Format("<processLot:{0}><site:{1}><mode:{2}>", trayID, param[getVarName(p => cfparam.site)], getid.CellListRequest.mode);
                    cellListResponse response = wsProxy.getCellListByTrayId(getid).@return;
                    cellLists = response.sfcList;
                    sMsg = response.message;
                    iRtn = response.code;
                    mescode = iRtn;
                }
                catch (WebException we)
                {
                    cellLists = null;
                    sMsg = we.Message;
                    iRtn = 102;
                }
                finally
                {
                    wsProxy.Dispose();
                }
                if (cellLists != null)
                {
                    StringBuilder sb = new StringBuilder(string.Format("<Message:{0}>", sMsg));
                    for (int k = 0; k < cellLists.Length; k++)
                    {
                        sb.AppendFormat("<{0}#:{1}>", k, cellLists[k]);
                    }
                    sMsg = sb.ToString();
                }
            }
            ts = stopWatch.ElapsedMilliseconds;
            stopWatch.Stop();

            saveLog.saveMesLog("getCellListByTrayId", trayID, ts, sParamMsg, iRtn.ToString(), sMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                                  iRtn == 99 ? ResultOption.参数设置异常 :
                                  iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }
        /// <summary>
        /// 获取最终电芯结果与条码
        /// </summary>
        /// <param name="sTrayNo">托盘条码</param>
        /// <param name="nextOperation">下工序operation</param>
        /// <param name="soperation"></param>
        /// <param name="sfcs"></param>
        /// <param name="results"></param>
        /// <param name="mescode"></param>
        /// <param name="sErrMsg"></param>
        /// <returns></returns>
        public ResultOption getCurrentProcessLotResult(string sTrayNo,string interfaceName, string nextOperation, out string[] soperation, out string[] sfcs, out string[] results, out int mescode, out string sErrMsg, string sCellFlag = "001CB6H000000") //获取最终电芯结果与条码
        {
            int iRtn = 99;
            long ts = -1;
            sfcs = null;
            results = null;
            sErrMsg = "";
            soperation = null;
            mescode = -1;
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            { 
                if (sTrayNo == null || sTrayNo.Length == 0)
                {
                    sErrMsg = "输入托盘条码不能为空";
                }
                else
                {
                    

                    if (string.IsNullOrEmpty(sErrMsg))
                    { 
                        param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                        if (param.Keys.Count == 0)
                        {
                            sErrMsg = "接口参数未设置！";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                sErrMsg = ex.Message;
            }
            string sParamMsg = "";
            if (string.IsNullOrEmpty(sErrMsg))
            {

                //20210429
                string[] sCellList2 = null;
                int iCellCount2 = 0;
                int mescode2 = -1;
                string sMsg2 = "";
                try
                {
                    ResultOption RtnResult2 = getCellListByTrayId(sTrayNo, out sCellList2, out iCellCount2, out mescode2, out sMsg2);
                }
                catch (Exception ex)
                {
                    sMsg2 = ex.Message;
                }

                CtiGetCurrentProcessLotResultServiceService wsProxy = new CtiGetCurrentProcessLotResultServiceService();
                try
                {
                    NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;//超时时间，单位是毫秒。
                    wsProxy.Credentials = verifiedLogon;      //验证信息
                    wsProxy.PreAuthenticate = true;
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);

                    getCurrentProcessLotResultRequest request = new getCurrentProcessLotResultRequest();
                    request.operation = nextOperation; //param[getVarName(p => cfparam.operation)];//"ASSEM6"; //ASSEM6下个工序（包膜）FINSP5
                    request.operationRevision = param[getVarName(p => cfparam.operationRevision)];//"#";
                    request.processLot = sTrayNo;
                    request.site = param[getVarName(p => cfparam.site)];////"2001";
                    request.user = param[getVarName(p => cfparam.user)];// "44420";
                    sParamMsg = string.Format("<processLot:{0}><site:{1}><operation:{2}><operationRevision:{3}>",
                                                sTrayNo, param[getVarName(p => cfparam.site)], param[getVarName(p => cfparam.operation)],
                                                param[getVarName(p => cfparam.operationRevision)]);
                    stopWatch.Start();
                    ctiGetCurrentProcessLotResult getResult = new ctiGetCurrentProcessLotResult();
                    getResult.GetCurrentProcessLotResultRequest = request;
                    ctiGetCurrentProcessLotResultResponse response = wsProxy.ctiGetCurrentProcessLotResult(getResult);
                    customSfcArrayData[] resultArray = response.@return.sfcArray;
                    ts = stopWatch.ElapsedMilliseconds;
                    stopWatch.Stop();
                    iRtn = response.@return.code;
                    mescode = iRtn;
                    sErrMsg = response.@return.message;
                    if (resultArray != null && sCellList2 != null)
                    {
                        StringBuilder sb = new StringBuilder(string.Format("<Msg:{0}>", sErrMsg));
                        sfcs = new string[sCellList2.Length];
                        results = new string[sCellList2.Length];
                        soperation = new string[sCellList2.Length];

                        Dictionary<string, customSfcArrayData> sfcDic = new Dictionary<string, customSfcArrayData>();
                        for (int i = 0; i < resultArray.Length; i++)//???
                        {
                            if (!sfcDic.ContainsKey(resultArray[i].sfc))
                            {
                                sfcDic.Add(resultArray[i].sfc, resultArray[i]);
                            }
                        }

                        for (int i = 0; i < sCellList2.Length; i++)
                        {
                            string sfc = sCellList2[i];
                            if (!string.IsNullOrEmpty(sfc) && sfcDic.ContainsKey(sfc))
                            {
                                sfcs[i] = sfcDic[sfc].sfc;
                                results[i] = sfcDic[sfc].code;
                                soperation[i] = sfcDic[sfc].operation;
                            }
                            else
                            {
                                sfcs[i] = "";
                                results[i] = "";
                                soperation[i] = "";
                            }

                            sb.AppendFormat("<sfc:{0};code:{1};operation:{2}>", sfcs[i], results[i], soperation[i]);

                        }

                        sErrMsg = sb.ToString();
                    }
                }
                catch (Exception e)
                {
                    iRtn = 102;
                    sfcs = null;
                    results = null;
                    sErrMsg = e.Message;
                    soperation = null;
                }
                finally
                {
                    wsProxy.Dispose();
                }
            }
            saveLog.saveMesLog("ctiGetCurrentProcessLotResult", sTrayNo, ts, sParamMsg, iRtn.ToString(), sErrMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                            iRtn == 99 ? ResultOption.参数设置异常 :
                            iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }

        /// <summary>
        /// 检验托盘合法性
        /// </summary>
        /// <param name="sTrayID">托盘条码</param>
        /// <param name="sMsg">返回调用信息</param>
        /// <returns></returns>
        public ResultOption miCheckProcessLot(string sTrayID, out string mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = 0;
            sMsg = "";
            mescode = "";
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();

            StringBuilder sParamMsg = new StringBuilder();
            if (string.IsNullOrEmpty(sMsg))
            {
                string[] tempCellFlag = sCellFlag.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries);
                string[] tempMescode = new string[tempCellFlag.Length];
                for (int i = 0; i < tempCellFlag.Length; i++)
                {

                    string tempMsg = "";
                    stopWatch.Restart();
                    Dictionary<string, string> param = new Dictionary<string, string>();
                    string interfaceName = "miCheckProcessLot";
                    param = GetInterFaceConfigByMySql(tempCellFlag[i], interfaceName);
                    if (param.Keys.Count == 0)
                    {
                        tempMsg = "托盘" + sTrayID + "对应的绑定电芯前13位" + tempCellFlag[i] + " 接口参数未设置！";
                        sMsg += tempMsg;
                        iRtn = 99;
                    }

                    if (string.IsNullOrEmpty(tempMsg))
                    {
                        MiCheckProcessLotServiceService wsProxy = new MiCheckProcessLotServiceService();
                        try
                        {
                            wsProxy.Credentials = new System.Net.NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);      //验证信息
                            wsProxy.PreAuthenticate = true;
                            wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;//超时时间，单位是毫秒。
                            wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);

                            checkProcessLotRequest Request = new checkProcessLotRequest();
                            Request.site = param[getVarName(p => cfparam.site)];// "2001";
                            Request.processLot = sTrayID;//"G3800005";
                            sParamMsg.AppendFormat("<processLot:{0}><site:{1}>", sTrayID, Request.site);
                            miCheckProcessLot chkProcessLot = new miCheckProcessLot();
                            chkProcessLot.Request = Request;

                            miCheckProcessLotResponse Response = new miCheckProcessLotResponse();
                            Response = wsProxy.miCheckProcessLot(chkProcessLot);
                            tempMsg = Response.@return.message;
                            string sRtn = Response.@return.code;
                            //mescode = sRtn;
                            tempMescode[i] = sRtn;
                            int iTempRtn = -1;
                            if (!int.TryParse(sRtn, out iTempRtn))
                            {
                                tempMsg = string.Format("<Rtncode:{0}><RtnMessage:{1}>\r\n", sRtn, tempMsg);
                            }
                            iRtn = iTempRtn;
                            if (iRtn != 0)
                            {
                                sMsg += tempMsg;
                                //break;
                            }
                        }
                        catch (Exception ex)
                        {
                            tempMsg = ex.Message;
                            sMsg += tempMsg;
                            iRtn = 102;
                            //break;
                        }
                        finally
                        {
                            wsProxy.Dispose();

                        }
                    }

                    foreach (var item in tempMescode)
                    {
                        mescode += item + "-";
                    }
                    mescode = mescode.TrimEnd(new char[] { '-' });
                    ts = stopWatch.ElapsedMilliseconds;
                    stopWatch.Stop();
                    saveLog.saveMesLog("miCheckProcessLot", sTrayID, ts, sParamMsg.ToString(), iRtn.ToString(), tempMsg);
                    System.Threading.Thread.Sleep(200);
                }


            }
            else
            {
                ts = stopWatch.ElapsedMilliseconds;
                stopWatch.Stop();
                saveLog.saveMesLog("miCheckProcessLot", sTrayID, ts, sParamMsg.ToString(), iRtn.ToString(), sMsg);
            }
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                                   iRtn == 99 ? ResultOption.参数设置异常 :
                                   iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }
        /// <summary>
        /// 校验电芯合法性
        /// </summary>
        /// <param name="sBattCode">电芯条码</param>
        /// <param name="sMsg">返回调用信息</param>
        /// <returns></returns>
        public ResultOption miCheckSFCStatus(string sBattCode, string interfaceName, out int mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = 0;
            sMsg = "";
            mescode = -1;
            StringBuilder sParamMsg = new StringBuilder();
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            {
                if (sBattCode == null || sBattCode.Length == 0)
                {
                    sMsg = "输入电芯条码不能为空";
                }
                else
                {
                    if (string.IsNullOrEmpty(sMsg))
                    {
                        if (!string.IsNullOrEmpty(sCellFlag))
                        {
                            param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                            if (param.Keys.Count == 0)
                            {
                                sMsg = "接口参数未设置！";
                            }
                        }
                        else
                        {
                            sMsg = "输入电芯" + sBattCode + "未设置mes标志位或与托盘绑定的标志位 " + sCellFlag;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                sMsg = ex.Message;
            }
            if (string.IsNullOrEmpty(sMsg))
            {
                MiCheckSFCStatusExServiceService wsProxy = new MiCheckSFCStatusExServiceService();
                try
                {
                    stopWatch.Start();
                    wsProxy.Credentials = new System.Net.NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);      //验证信息
                    wsProxy.PreAuthenticate = true;
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]); //50000;//超时时间，单位是毫秒。
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// + GetUrlLast(wsProxy.Url);

                    changeSFCStatusExRequest Request = new changeSFCStatusExRequest();
                    Request.site = param[getVarName(p => cfparam.site)];// "2001";
                    Request.operation = param[getVarName(p => cfparam.operation)];// "STADB1";
                    Request.operationRevision = param[getVarName(p => cfparam.operationRevision)];// "#";
                    Request.sfc = sBattCode;// "15F7062A2681";
                    sParamMsg.AppendFormat("<sfc:{0}><site:{1}><operation:{2}><operationrevision:{3}>", sBattCode, Request.site, Request.operation, Request.operationRevision);
                    miCheckSFCStatusEx miChkSFCStatusEx = new miCheckSFCStatusEx();
                    miChkSFCStatusEx.ChangeSFCStatusExRequest = Request;

                    miCheckSFCStatusExResponse Response = wsProxy.miCheckSFCStatusEx(miChkSFCStatusEx);
                    sMsg = Response.@return.message;
                    iRtn = Response.@return.code;
                    mescode = iRtn;
                }
                catch (Exception ex)
                {
                    sMsg = ex.Message;
                    iRtn = 102;
                }
                finally
                {
                    wsProxy.Dispose();
                }
            }
            ts = stopWatch.ElapsedMilliseconds;
            stopWatch.Stop();
            saveLog.saveMesLog("miCheckSFCStatusEx", sBattCode, ts, sParamMsg.ToString(), iRtn.ToString(), sMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                                   iRtn == 99 ? ResultOption.参数设置异常 :
                                   iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }
        /// <summary>
        /// 电芯绑定托盘 0=ok
        /// </summary>
        /// <param name="sTrayID">被绑定的托盘条码</param>
        /// <param name="sBatt">要绑定的电芯条码</param>
        /// <param name="iPosition">绑定通道</param>
        /// <param name="sMsg"></param>
        /// <returns></returns>
        public ResultOption MiBindSFCintoTray(string sTrayID, string interfaceName, string sBatt, int iPosition, out int mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = 0;
            sMsg = "";
            mescode = -1;
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            {
                if (sTrayID == null || sTrayID.Length == 0)
                {
                    sMsg = "输入托盘条码不能为空";
                }
                else
                {
                    if (string.IsNullOrEmpty(sMsg))
                    {
                        if (!string.IsNullOrEmpty(sCellFlag))
                        {
                            param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                            if (param.Keys.Count == 0)
                            {
                                sMsg = "接口参数未设置！";
                            }
                        }
                        else
                        {
                            sMsg = "输入托盘" + sTrayID + "未找到任何绑定的电芯条码,请确定该托盘是否经由设备绑盘或手动录入托盘与电芯的关系到数据库中" + sCellFlag;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                sMsg = ex.Message;
            }
            string sParamMsg = "";
            if (string.IsNullOrEmpty(sMsg))
            {
                MiBindSFCintoTrayServiceService wsProxy = new MiBindSFCintoTrayServiceService();
                try
                {
                    wsProxy.Credentials = new System.Net.NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);      //验证信息
                    wsProxy.PreAuthenticate = true;
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;//超时时间，单位是毫秒。

                    bindSFCintoTrayRequest Request = new bindSFCintoTrayRequest();
                    Request.mode = MiBindSFCintoTrayService.ModeTrayMatrix.COLUMNFIRST;
                    Request.position = iPosition;
                    Request.sfc = sBatt;// "15F7062A2694";
                    Request.site = param[getVarName(p => cfparam.site)]; //"2001";
                    Request.trayId = sTrayID;//"G3800005";

                    miBindSFCintoTray miBdSFCintoTray = new miBindSFCintoTray();
                    miBdSFCintoTray.BindSFCintoTrayRequest = Request;
                    sParamMsg = string.Format("<site:{0}><traycode:{1}><sfc:{2}><position:{3}><mode:{4}>", param[getVarName(p => cfparam.site)], sTrayID, sBatt, iPosition, Request.mode.ToString());
                    miBindSFCintoTrayResponse Response = wsProxy.miBindSFCintoTray(miBdSFCintoTray);
                    sMsg = Response.@return.message;
                    iRtn = Response.@return.code;
                    mescode = iRtn;
                }
                catch (Exception ex)
                {
                    sMsg = ex.Message;
                    iRtn = 102;
                }
                finally
                {
                    wsProxy.Dispose();
                }
            }
            ts = stopWatch.ElapsedMilliseconds;
            stopWatch.Stop();

            saveLog.saveMesLog("miBindSFCintoTray", sTrayID, ts, sParamMsg, iRtn.ToString(), sMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                                iRtn == 99 ? ResultOption.参数设置异常 :
                                iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }
        /// <summary>
        /// MES移除托盘中指定的电芯条码即解绑，0成功，>0失败
        /// </summary>
        /// <param name="trayID">托盘条码</param>
        /// <param name="cellName">电芯条码</param>
        /// <param name="sMsg">移除成功为空，否则返回错误信息</param>
        /// <returns></returns>
        public ResultOption RemoveCellFromTray(string trayID, string interfaceName, string cellName, out int mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = 0;
            sMsg = "";
            mescode = -1;
            string sParamMsg = "";
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            {
                if (trayID == null || trayID.Length == 0)
                {
                    sMsg = "输入托盘条码不能为空";
                }
                else
                {
                    if (string.IsNullOrEmpty(sMsg))
                    {
                        if (!string.IsNullOrEmpty(sCellFlag))
                        {
                            param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                            if (param.Keys.Count == 0)
                            {
                                sMsg = "接口参数未设置！";
                            }
                        }
                        else
                        {
                            sMsg = "输入托盘" + trayID + "未找到任何绑定的电芯条码,请确定该托盘是否经由设备绑盘或手动录入托盘与电芯的关系到数据库中" + sCellFlag;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                sMsg = ex.Message;
            }
            if (string.IsNullOrEmpty(sMsg))
            {
                CellTestIntegrationServiceService wsProxy = new CellTestIntegrationServiceService();
                try
                {
                    NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);
                    stopWatch.Start();
                    wsProxy.Credentials = verifiedLogon;
                    wsProxy.PreAuthenticate = true;
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);

                    removeCellFromTrayId removebattcell = new removeCellFromTrayId();
                    removebattcell.SfcRemovalRequest = new sfcRemovalRequest();
                    removebattcell.SfcRemovalRequest.site = param[getVarName(p => cfparam.site)];// "2001";
                    removebattcell.SfcRemovalRequest.processLot = trayID;
                    removebattcell.SfcRemovalRequest.sfc = cellName;
                    sParamMsg = string.Format("<site:{0}><traycode:{1}><sfc:{2}>", param[getVarName(p => cfparam.site)], trayID, cellName);
                    sfcRemovalResponse response = wsProxy.removeCellFromTrayId(removebattcell).@return;
                    sMsg = response.message;
                    iRtn = response.code;
                    mescode = iRtn;
                }
                catch (Exception ex)
                {
                    sMsg = ex.Message;
                    iRtn = 102;
                }
                finally
                {
                    wsProxy.Dispose();
                }
            }
            ts = stopWatch.ElapsedMilliseconds;
            stopWatch.Stop();


            saveLog.saveMesLog("removeCellFromTrayId", trayID, ts, sParamMsg, iRtn.ToString(), sMsg);
            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                               iRtn == 99 ? ResultOption.参数设置异常 :
                               iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }
        private Dictionary<string,string> GetInterFaceConfigByMySql(string cellFlag,string interfaceName)
        {
            Dictionary<string, string> dicOutRtn = new Dictionary<string, string>(); 
            List<sys_mes_config_table> temp = GetMesConfigs?.Invoke();
            if (temp != null && temp.Count() > 0)
            {
                foreach (var item in temp.Where(a=> a.mes_interfacename == interfaceName && a.CellFlag == cellFlag))
                {
                    string sName = item.mes_ParamName;
                    string sValue = item.mes_ParamValue;
                    if (!string.IsNullOrEmpty(sName))
                    {
                        if (!dicOutRtn.ContainsKey(sName))
                        {
                            dicOutRtn.Add(sName, sValue);
                        }
                        else
                        {
                            dicOutRtn[sName] = sValue;
                        }
                    }
                }
            }
            return dicOutRtn;
        }
        /// <summary>
        /// 解绑整个托盘的电芯
        /// </summary>
        /// <param name="trayid">托盘条码</param>
        /// <param name="msg">0成功 返回空字符串，>0失败,返回错误信息字符串</param>
        /// <returns></returns>
        public ResultOption ReleaseTrayId(string trayid,string interfaceName, out int mescode, out string sMsg, string sCellFlag = "001CB6H000000")
        {
            int iRtn = 99;
            long ts = 0;
            sMsg = "";
            mescode = -1;
            string sParamMsg = "";
            Dictionary<string, string> param = new Dictionary<string, string>();
            System.Diagnostics.Stopwatch stopWatch = new System.Diagnostics.Stopwatch();
            stopWatch.Start();
            try
            { 
                if (trayid == null || trayid.Length == 0)
                {
                    sMsg = "输入托盘条码不能为空";
                }
                else
                { 
                    if (string.IsNullOrEmpty(sMsg))
                    {
                        if (!string.IsNullOrEmpty(sCellFlag))
                        { 
                            param = GetInterFaceConfigByMySql(sCellFlag, interfaceName);
                            if (param.Keys.Count == 0)
                            {
                                sMsg = "接口参数未设置！";
                            }
                        }
                        else
                        {
                            sMsg = "输入托盘" + trayid + "未找到任何绑定的电芯条码,请确定该托盘是否经由设备帮盘或手动录入托盘与电信的关系到数据库中" + sCellFlag;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                sMsg = ex.Message;
            }
            if (string.IsNullOrEmpty(sMsg))
            {
                CellTestIntegrationServiceService wsProxy = new CellTestIntegrationServiceService();
                try
                {
                    NetworkCredential verifiedLogon = new NetworkCredential(param[getVarName(p => cfparam.user)], param[getVarName(p => cfparam.psw)]);//("60003522", "jiazhao123456", null);

                    wsProxy.Credentials = verifiedLogon;
                    wsProxy.PreAuthenticate = true;
                    wsProxy.Timeout = int.Parse(param[getVarName(p => cfparam.timeout)]);// 50000;
                    wsProxy.Url = param[getVarName(p => cfparam.url)];// +GetUrlLast(wsProxy.Url);

                    stopWatch.Start();
                    releaseTrayId releasetray = new releaseTrayId();
                    releasetray.ProcessLotReleaseRequest = new processLotReleaseRequest();
                    releasetray.ProcessLotReleaseRequest.site = param[getVarName(p => cfparam.site)];// "2001";
                    releasetray.ProcessLotReleaseRequest.processLot = trayid;

                    processLotReleaseResponse releaseResponse = wsProxy.releaseTrayId(releasetray).@return;
                    sMsg = releaseResponse.message;
                    iRtn = releaseResponse.code;
                    mescode = iRtn;
                    sParamMsg = string.Format("<processLot:{0}><site:{1}>", trayid, param[getVarName(p => cfparam.site)]);
                    string sErrMsg = ""; 
                }
                catch (Exception ex)
                {
                    sMsg = ex.Message;
                    iRtn = 102;
                }
                finally
                {
                    wsProxy.Dispose();
                }
            }
            ts = stopWatch.ElapsedMilliseconds;
            stopWatch.Stop();

            saveLog.saveMesLog("releaseTrayId", trayid, ts, sParamMsg, iRtn.ToString(), sMsg);


            ResultOption rtnResult = iRtn == 0 ? ResultOption.接口返回成功 :
                              iRtn == 99 ? ResultOption.参数设置异常 :
                              iRtn == 102 ? ResultOption.接口返回异常 : ResultOption.接口返回失败;
            return rtnResult;
        }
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

            dataCollectResultArrayDataOcv[] results = Response.@return.resultArray;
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
        private static string getVarName(System.Linq.Expressions.Expression<Func<string, string>> exp)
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

    public enum ResultOption
    {
        参数设置异常 = 99,
        接口返回成功 = 100,
        接口返回失败 = 101,
        接口返回异常 = 102
    }
    public struct ConfigParam
    {
        public string site;
        public string resource;
        public string executeMode;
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

    public class SaveMesLog
    {
        private string _sPath = @"D:\MESLOG\";
        public string sPath
        {
            get { return _sPath; }
        }
        public string _sMsg = "";

        public SaveMesLog()
        {
            if (!System.IO.Directory.Exists(_sPath))
                System.IO.Directory.CreateDirectory(_sPath);
        }

        public void saveMesLog(string sInterfaceMsg, string SFC, long iRunTime, string sParams, string sRtnStatus, string sRtnMsg)
        {
            //时间，调用接口，耗时，接口参数，外部参数， 返回状态，返回信息
            bool blExist = true;

            if (!System.IO.Directory.Exists(_sPath + sInterfaceMsg + "\\"))
                System.IO.Directory.CreateDirectory(_sPath + sInterfaceMsg + "\\");

            if (!System.IO.File.Exists(_sPath + sInterfaceMsg + "\\" + DateTime.Now.ToString("yyyyMMdd") + ".csv"))
            {
                blExist = false;
            }
            string sFileName = _sPath + sInterfaceMsg + "\\" + DateTime.Now.ToString("yyyyMMdd") + ".csv";
            System.IO.FileStream fs = new System.IO.FileStream(sFileName, System.IO.FileMode.Append, System.IO.FileAccess.Write, System.IO.FileShare.ReadWrite);
            System.IO.StreamWriter sw = new System.IO.StreamWriter(fs, Encoding.Default);
            sw.AutoFlush = true;
            try
            {
                if (!blExist)
                    sw.WriteLine("SFC,调用时间,耗时,接口调用传参,返回代码,返回信息");
                string sWrMsg = SFC + "," + DateTime.Now.ToString() + "," + iRunTime + "," + sParams + "," + sRtnStatus + "," + sRtnMsg;
                sw.WriteLine(sWrMsg);
                sw.Close();
            }
            catch (Exception ex)
            {
                _sMsg = ex.Message;
            }
            finally
            {
                sw.Dispose();
            }
        }
    }
}
