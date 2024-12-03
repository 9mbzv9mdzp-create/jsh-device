
using ApiHandle.Models;
using ApiHandle.NDMes;
using System.Collections.Generic;
using System.Reflection;

namespace ApiHandle
{
    public class CMES
    {


        public string UploadOCVMES(UploadOCVData data)
        {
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
    }
}
