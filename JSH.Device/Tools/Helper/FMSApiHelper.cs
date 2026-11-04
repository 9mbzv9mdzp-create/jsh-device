using ApiHandle;
using ApiHandle.CellTestIntegrationService;
using ApiHandle.Models;
using DocumentFormat.OpenXml.Spreadsheet;
using Helper;
using JSH.Device;
using JSH.Device.Tools.Helper.Models;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Helper
{
    public class FMSApiHelper
    {
        public string URL { get; set; }
        public FMSApiHelper(string url)
        {
            URL = url;
        }
        public string GetToken()
        {
            var token = Task.Run(() => HttpHelper.Post<ApiResult, userLoginDTO>(URL + "api/User/Login", new userLoginDTO { UserName = "admin", PassWord = "admin" })).Result.data;
            return JObject.Parse(token.ToString())["token"].ToString();
        }
        public ApiResult GetHeart()
        {
            return Task.Run(() => HttpHelper.Get<ApiResult>(URL + "api/Tool/GetSystemTime")).Result;
        }
        /// <summary>
        /// 托盘校验
        /// </summary>
        /// <param name="checkTray"></param>
        /// <returns></returns>
        public ApiResult CheckTray(fmsCheckTray checkTray)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsCheckTray>(URL + "api/Tray/CheckTray_MES", checkTray, "Bearer " + GetToken())).Result;
        }

        /// <summary>
        /// 电芯校验
        /// </summary>
        /// <param name="checkBattery"></param>
        /// <returns></returns>
        public ApiResult CheckBattery(fmsCheckBattery checkBattery)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsCheckBattery>(URL + "api/Battery/CheckBattery_MES", checkBattery, "Bearer" + GetToken())).Result;
        }
        /// <summary>
        /// 多电芯绑盘
        /// </summary>
        /// <param name="fmsMultiCell"></param>
        /// <returns></returns>
        public ApiResult BindAllCellWithTray(fmsMultiCellWithTray fmsMultiCell)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsMultiCellWithTray>(URL + "api/Group/BindMultiCellWithTray_MES", fmsMultiCell, "Bearer " + GetToken())).Result;
        }
        /// <summary>
        /// 多电芯解绑
        /// </summary>
        /// <param name="fmsMultiCell"></param>
        /// <returns></returns>
        public ApiResult UnBindMultiCellWithTray(fmsMultiCellWithTray fmsMultiCell)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsMultiCellWithTray>(URL + "api/Group/UnBindMultiCellWithTray_MES", fmsMultiCell, "Bearer " + GetToken())).Result;
        }
        /// 获取托盘信息
        /// </summary>
        /// <param name="trayCode"></param>
        /// <param name="operation"></param>
        /// <returns></returns>
        public ApiResult GetTrayInfo(string trayCode, string operation)
        {
            return Task.Run(() =>
            HttpHelper.Get<ApiResult>(URL + "api/Tray/GetTrayInfoById?TrayCode=" + trayCode + "&operation=" + operation)).Result;
        }
        /// <summary>
        /// 获取托盘状态
        /// </summary>
        /// <param name="trayCode"></param>
        /// <returns></returns>
        public ApiResult GetTrayStatus(string trayCode)
        {
            return Task.Run(() =>
            HttpHelper.Get<ApiResult>(URL + "api/Tray/GetTrayStatusById?TrayCode=" + trayCode)).Result;
        }
        /// <summary>
        /// 获取分选结果
        /// </summary>
        /// <param name="fmsCheckTray"></param>
        /// <returns></returns>
        public ApiResult GetCellTestResultByTrayld_MES(fmsCellTestResult fmsCellTest)
        {
            return Task.Run(() =>
            HttpHelper.Post<ApiResult, fmsCellTestResult>(URL + "api/Tray/getCellTestResultByTrayld_MES", fmsCellTest)).Result;
        }

        /// <summary>
        /// 获取电芯列表
        /// </summary> 
        /// <returns></returns>
        public ApiResult GetTrayInfo(string trayCode)
        {
            return Task.Run(() =>
            HttpHelper.Get<ApiResult>(URL + "api/MesService/getCellListByTrayId?TrayCode=" + trayCode)).Result;
        }
        /// <summary>
        /// 根据托盘条码获取电芯通道和条码
        /// </summary>
        /// <param name="trayCode">托盘条码</param>
        /// <returns></returns>
        public ApiResult GetCellListByTrayId(string trayCode)
        {
            return Task.Run(() =>
            HttpHelper.Post<ApiResult, trayCodeDto>(URL + "api/Tray/GetTrayStatusWithBattery", new trayCodeDto { trayCode = trayCode })).Result;

        }
        /// <summary>
        /// 获取托盘绑定电芯的参数依赖
        /// </summary>
        /// <returns></returns>
        public ApiResult<List<DependencyListdto>> GetBindingDependencyList(trayCodeDto dto)
        {
            return Task.Run(() =>
            HttpHelper.Post<ApiResult<List<DependencyListdto>>, trayCodeDto>(URL + "/api/Tray/GetBindingDependencyList", dto)).Result;
        }
        /// <summary>
        /// ocv数据上传并过站
        /// </summary>
        public ApiResult OCVUpdataAndProcess(passStationAllTrayDTO passStationAllTrayDTO)
        {
            return Task.Run(() =>
            HttpHelper.Post<ApiResult, passStationAllTrayDTO>(URL + "api/DataTest/PassStation", passStationAllTrayDTO)).Result;
        }
        /// <summary>
        /// 修改盘状态（异常盘）
        /// </summary>
        /// <param name="trayCode"></param>
        /// <param name="isError">0 正常， 1 异常</param>
        /// <returns></returns>
        public ApiResult UpdataTrayInfo(string trayCode, int isError)
        {
            return Task.Run(() =>
            HttpHelper.Get<ApiResult>(URL + "api/Tray/UpdataTrayInfo?TrayCode=" + trayCode + "&isError=" + isError)).Result;
        }
        /// <summary>
        /// 完工接口
        /// </summary> 
        /// <returns></returns>
        public CaResult catlProcessFinishedByDevice(ZD_catIProcessFinishedByDevice OcvProcessComplete)
        {
            return Task.Run(() =>
            HttpHelper2.Instance.Post<CaResult, ZD_catIProcessFinishedByDevice>(URL + "fms/restful/api/v3/process/catlProcessFinishedByDevice", OcvProcessComplete)).Result;
        }
        /// <summary>
        /// 呼叫工装
        /// </summary> 
        /// <returns></returns>
        public ZD_Result applyToolsByDevice(ZD_applyToolsByDevice applytool)
        {
            return Task.Run(() =>
            HttpHelper2.Instance.Post<ZD_Result, ZD_applyToolsByDevice>(URL + "fms/restful/api/v3/tooling/applyToolsByDevice", applytool)).Result;
        }
        /// <summary>
        /// 获取电芯列表
        /// </summary> 
        /// <returns></returns>
        public ZD_Result queryAssembleInfo(ZD_queryAssembleInfo trayInfo)
        {
            return Task.Run(() =>
            HttpHelper2.Instance.Post<ZD_Result, ZD_queryAssembleInfo>(URL + "fms/restful/api/v3/material/queryAssembleInfo", trayInfo)).Result;
        }
        public ZD_Result postDeviceStatus(ZD_DeviceStatus deviceStatus)
        {
            return Task.Run(() =>
            HttpHelper2.Instance.Post<ZD_Result, ZD_DeviceStatus>(URL + "fms/restful/api/v3/inventory/postDeviceStatus", deviceStatus)).Result;
        }
        public ZD_Result deviceError(ZD_DeviceError deviceerror)
        {
            return Task.Run(() =>
            HttpHelper2.Instance.Post<ZD_Result, ZD_DeviceError>(URL + "fms/restful/api/v3/issue/deviceError", deviceerror)).Result;
        }
        /// <summary>
        /// 工装测试完成排库位
        /// </summary> 
        /// <returns></returns>
        public ZD_Result noticeTakeOutByDevice(ZD_noticeTakeOutByDevice noticeTakeOutByDevice)
        {
            return Task.Run(() =>
            HttpHelper2.Instance.Post<ZD_Result, ZD_noticeTakeOutByDevice>(URL + "fms/restful/api/v3/process/noticeTakeOutByDevice", noticeTakeOutByDevice)).Result;
        }
    }
    #region fms
    public class userLoginDTO
    {
        public string UserName { get; set; }
        public string PassWord { get; set; }
        public string CardNum { get; set; }
    }
    public class ApiResult
    {
        public int code { get; set; }
        public string msg { get; set; }
        /// <summary>
        /// 如果data值为null，则忽略序列化将不会返回data字段
        /// </summary>
        [JsonProperty(NullValueHandling = NullValueHandling.Ignore)]
        public object data { get; set; }

        /// <summary>
        /// 初始化一个新创建的APIResult对象，使其表示一个空消息
        /// </summary>
        public ApiResult()
        {
        }

        /// <summary>
        /// 初始化一个新创建的 ApiResult 对象
        /// </summary>
        /// <param name="code"></param>
        /// <param name="msg"></param>
        public ApiResult(int code, string msg)
        {
            this.code = code;
            this.msg = msg;
        }
    }
    public class ApiResult<T>
    {
        public int code { get; set; }
        public string msg { get; set; }
        /// <summary>
        /// 如果data值为null，则忽略序列化将不会返回data字段
        /// </summary>
        [JsonProperty(NullValueHandling = NullValueHandling.Ignore)]
        public T data { get; set; }

        /// <summary>
        /// 初始化一个新创建的APIResult对象，使其表示一个空消息
        /// </summary>
        public ApiResult()
        {
        }

        /// <summary>
        /// 初始化一个新创建的 ApiResult 对象
        /// </summary>
        /// <param name="code"></param>
        /// <param name="msg"></param>
        public ApiResult(int code, string msg)
        {
            this.code = code;
            this.msg = msg;
        }
    }
    public class CaResult
    {
        public int statusCode { get; set; }
        public string stautsMessage { get; set; }
        /// <summary>
        /// 如果data值为null，则忽略序列化将不会返回data字段
        /// </summary>
        //[JsonProperty(NullValueHandling = NullValueHandling.Ignore)]
        //public object data { get; set; }

        /// <summary>
        /// 初始化一个新创建的APIResult对象，使其表示一个空消息
        /// </summary>
        public CaResult()
        {
        }

        /// <summary>
        /// 初始化一个新创建的 ApiResult 对象
        /// </summary>
        /// <param name="code"></param>
        /// <param name="msg"></param>
        public CaResult(int code, string msg)
        {
            this.statusCode = code;
            this.stautsMessage = msg;
        }
    }

    public class ZD_Result
    {
        /// <summary>
        /// 请求结果状态码  0:正常  非0:异常
        /// </summary>
        public int statusCode { get; set; }
        /// <summary>
        /// 请求结果信息
        /// </summary>
        public string statusMessage { get; set; }
        /// <summary>
        /// 托盘编号
        /// </summary>
        public string containerCode { get; set; }
        /// <summary>
        /// 托盘类型  常规托盘，1 号托盘，2号托盘......
        /// </summary>
        public string containerType { get; set; }
        /// <summary>
        /// 生产批次
        /// </summary>
        public string productLot { get; set; }
        /// <summary>
        /// 工序编号   区分注液，高温，化成，静置等工序；中鼎WCS 流量控制时用;
        /// </summary>
        public string processCode { get; set; }
        /// <summary>
        /// 通道策略   N 型排序，按列计数Z 型排序，按行计数U 型排序，按列头尾衔接计数
        /// </summary>
        public string channelPolicy { get; set; }
        /// <summary>
        /// 扩展信息  默认为空
        /// </summary>
        public Dictionary<string, string> extend { get; set; }
        /// <summary>
        /// 物料信息集合   物料信息集合长度为0 时表示空托
        /// </summary>
        [JsonProperty(NullValueHandling = NullValueHandling.Ignore)]
        public object materials { get; set; }

        public ZD_Result()
        {
        }

        public ZD_Result(int code, string msg)
        {
            this.statusCode = code;
            this.statusMessage = msg;
        }

    }
    #endregion
}
