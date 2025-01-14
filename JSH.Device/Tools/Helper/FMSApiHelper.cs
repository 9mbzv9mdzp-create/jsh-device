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
        /// <summary>
        /// 多电芯绑盘
        /// </summary>
        /// <param name="fmsMultiCell"></param>
        /// <returns></returns>
        public ApiResult BindAllCellWithTray(fmsMultiCellWithTray fmsMultiCell)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsMultiCellWithTray>(URL + "api/Group/BindMultiCellWithTray", fmsMultiCell, "Bearer " + GetToken())).Result;
        }
        /// <summary>
        /// 多电芯解绑
        /// </summary>
        /// <param name="fmsMultiCell"></param>
        /// <returns></returns>
        public ApiResult UnBindMultiCellWithTray(fmsMultiCellWithTray fmsMultiCell)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsMultiCellWithTray>(URL + "api/Group/UnBindMultiCellWithTray", fmsMultiCell, "Bearer " + GetToken())).Result;
        }
        /// <summary>
        /// 获取电源结果
        /// </summary>
        /// <param name="fmsSelectData"></param>
        /// <returns></returns>
        public ApiResult SelectDataResultList(fmsSelectDataResultList fmsSelectData)
        {
            return Task.Run(() => HttpHelper.Post<ApiResult, fmsSelectDataResultList>(URL + "api/Group/SelectDataResultList", fmsSelectData, "Bearer " + GetToken())).Result;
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
