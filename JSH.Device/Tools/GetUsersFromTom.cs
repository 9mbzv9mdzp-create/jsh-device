using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using ApiHandle;
using Communication.MsgBase;
using DataBase.Entity;

namespace JSH.Device.Tools
{
    public class GetUsersFromTom:SimpleMsgBase
    {
        public GetUsersFromTom(bool enable , int hours)
        {
            if (!enable)
                return;
            if (hours < 1 || hours > 25)
            {
                hours = 1;
            }
            //在初始化的时候 调用一次同步
            SyncUserRole();
            System.Timers.Timer _timer = new System.Timers.Timer();
            _timer = new System.Timers.Timer();
            _timer.Interval = hours * 60 * 60 * 1000;
            _timer.Elapsed += _timer_Elapsed; ;
            _timer.Start();
        }

        private void _timer_Elapsed(object sender, System.Timers.ElapsedEventArgs e)
        {
            SyncUserRole();
        }

        /// <summary>
        /// 同步用户角色
        /// </summary>
        public void SyncUserRole()
        {
            var formConfig = GlobalPara.BaseDA.GetCatlUserFroms(); 
            foreach (var Entity in formConfig)
            {

                string CheckResult = string.Empty; 
                //获取Token
                if (!string.IsNullOrEmpty(Entity.CheckType))
                {
                    switch (Entity.CheckType)
                    {
                        case "JWT校验":
                            if (!string.IsNullOrEmpty(Entity.CheckAPIType) && !string.IsNullOrEmpty(Entity.CheckAPIUrl) && !string.IsNullOrEmpty(Entity.CheckApiParameter))
                            {
                                switch (Entity.CheckAPIType)
                                {
                                    case "GET":
                                        Dictionary<string, object> GetValueList = JsonConvert.DeserializeObject<Dictionary<string, object>>(Entity.CheckApiParameter);
                                        CheckResult = HttpHelper2.Instance.Get(Entity.CheckAPIUrl, GetValueList);
                                        ShowMsg($"Get请求地址：{Entity.CheckAPIUrl}", $"请求参数：{Entity.CheckApiParameter},返回内容：{CheckResult}");
                                        break;
                                    case "POST":
                                        Dictionary<string, object> PostValueList = JsonConvert.DeserializeObject<Dictionary<string, object>>(Entity.CheckApiParameter);
                                        CheckResult = HttpHelper2.Instance.Post(Entity.CheckAPIUrl, PostValueList);
                                        ShowMsg($"Post请求地址：{Entity.CheckAPIUrl}", $"请求参数：{Entity.CheckApiParameter},返回内容：{CheckResult}");
                                        break;
                                }
                            }
                            break;
                        default:
                            ShowMsg($"没有[{Entity.CheckType}]校验类型 ,同步用户数据");
                            break;
                    }
                }
                //获取所有用户权限
                DataResult<UserData> DataResult = new DataResult<UserData>();
                if (!string.IsNullOrEmpty(Entity.GetUserAPIType) && !string.IsNullOrEmpty(Entity.GetUserAPIUrl) && !string.IsNullOrEmpty(Entity.GetUserApiParameter))
                {
                    switch (Entity.GetUserAPIType)
                    {
                        case "GET":
                            Dictionary<string, object> GetHeadList = string.IsNullOrEmpty(CheckResult) ? null : JsonConvert.DeserializeObject<Dictionary<string, object>>(CheckResult);
                            Dictionary<string, object> GetValueList = JsonConvert.DeserializeObject<Dictionary<string, object>>(Entity.GetUserApiParameter);
                            string GetResult = HttpHelper2.Instance.Get(Entity.GetUserAPIUrl, GetValueList, GetHeadList);
                            ShowMsg($"Get请求地址：{Entity.GetUserAPIUrl}", $"请求参数：{Entity.GetUserApiParameter},返回内容：{GetResult}");
                            DataResult = JsonConvert.DeserializeObject<DataResult<UserData>>(GetResult);
                            break;
                        case "POST":
                            Dictionary<string, object> PostHeadList = string.IsNullOrEmpty(CheckResult) ? null : JsonConvert.DeserializeObject<Dictionary<string, object>>(CheckResult);
                            Dictionary<string, object> PostValueList = JsonConvert.DeserializeObject<Dictionary<string, object>>(Entity.GetUserApiParameter);
                            string PostResult = HttpHelper2.Instance.Post(Entity.GetUserAPIUrl, PostValueList, PostHeadList);
                            ShowMsg($"Post请求地址：{Entity.GetUserAPIUrl}", $"请求参数：{Entity.GetUserApiParameter},返回内容：{PostResult}");
                            DataResult = JsonConvert.DeserializeObject<DataResult<UserData>>(PostResult);
                            break;
                    }
                }

                //接口返回是否成功 开始同步用户权限
                if (DataResult.Success)
                {
                    
                    var uList = GlobalPara.BaseDA.GetAllUser();
                    var rList = GlobalPara.BaseDA.GetRoles(); 

                    int SuccessCount = 0;
                    int MaxNewCount = 0;
                    ShowMsg("同步用户数据", $"接口请求数量：{DataResult.Data.list.Count}，开始进行同步用户");
                    foreach (User user in DataResult.Data.list)
                    {
                        var uEntity = uList.Where(w => w.suCardNum == user.card_id && w.suAccountNum == user.work_id ).FirstOrDefault();
                        sys_role rEntity = null;
                        if (uEntity == null)
                        {
                            rEntity = rList.Where(w => w.srJurisdiction == user.access_level.ToString()).FirstOrDefault();

                            uEntity = new sys_user()
                            {
                                suCardNum = user.card_id,
                                suAccountNum = user.work_id,
                                suPwd = Utility.Cryptography.MD5Encrypt(user.card_id + user.work_id + user.work_id), 
                                suSRID = rEntity == null ? 0 : (int)rEntity.ID,
                                suName = user.work_id, 
                                suBriefIntroduction = "",
                               
                            };
                            SuccessCount += GlobalPara.BaseDA.AddUser(uEntity) ? 1 : 0;
                            ShowMsg("同步用户数据", $"用户[{user.work_id}]添加成功！");
                        }
                        else
                        {
                            rEntity = rList.Where(w => w.ID == uEntity.suSRID).FirstOrDefault();
                            string Level = rEntity == null ? "0" : rEntity.srJurisdiction;
                            if (Level != user.access_level.ToString())
                            {
                                rEntity = rList.Where(w => w.srJurisdiction == user.access_level.ToString()).FirstOrDefault();
                                rEntity.srJurisdiction = user.access_level.ToString();
                                SuccessCount += GlobalPara.BaseDA.UpdateRole(rEntity) ? 0 : 1;
                                ShowMsg("同步用户数据", $"用户[{user.work_id}]更新成功！");
                            }
                            else
                            {
                                MaxNewCount++;
                                ShowMsg("同步用户数据", $"用户[{user.work_id}]已经是最新状态");
                            }
                        }

                        if (user.access_level >= 5 && rEntity != null)
                        {
                            //权限大于5 给予用户最大权限
                            var tempR = rList.Where(w => w.srJurisdiction.ToString() == user.access_level.ToString()).FirstOrDefault();
                            uEntity.suSRID = tempR.ID;
                            GlobalPara.BaseDA.UpdateUser(uEntity);
                        }

                    }
                    ShowMsg("同步用户数据", $"接口请求数量：{DataResult.Data.list.Count}，添加更新数量：{SuccessCount}，用户最新数量：{MaxNewCount}，丢失数量：{DataResult.Data.list.Count - SuccessCount - MaxNewCount}");
                }
            }
        }

        public override string ToString()
        {
            return "同步用户数据";
        }
    }


    public class DataResult<T>
    {
        /// <summary>
        /// 是否成功
        /// </summary>
        public bool Success { get; set; }

        /// <summary>
        /// 错误编码
        /// </summary>
        public int ErrorCode { get; set; }

        /// <summary>
        /// 返回信息
        /// </summary>
        public string Msg { get; set; }

        /// <summary>
        /// 返回信息
        /// </summary>
        public T Data { get; set; }
    }

    public class UserData
    {
        /// <summary>
        /// 时间戳
        /// </summary>
        public long timestamp { get; set; }

        /// <summary>
        /// 用户集合
        /// </summary>
        public List<User> list { get; set; }
    }

    public class User
    {
        /// <summary>
        /// 工号
        /// </summary>
        public string work_id { get; set; }

        /// <summary>
        /// 用户等级
        /// </summary>
        public int access_level { get; set; }

        /// <summary>
        /// 卡号
        /// </summary>
        public string card_id { get; set; }
    }
}
