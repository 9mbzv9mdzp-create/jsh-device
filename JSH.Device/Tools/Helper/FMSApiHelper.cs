using ApiHandle.CellTestIntegrationService;
using Helper;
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
            HttpHelper.Get<ApiResult>(URL + "api/MesService/getCellListByTrayId?trayCode=" + trayCode)).Result;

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
    #endregion
}
