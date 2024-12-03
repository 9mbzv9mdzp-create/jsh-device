using Communication.Configs;
using DataBase.Core;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.DAL
{
    public class SysDataAccess:GetDBBase
    {
        public SysDataAccess(DBConfig config) : base(config)
        { 
        }
        /// <summary>
        /// 登录
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        public bool Login(sys_user user)
        {
            var result = Db.Queryable<sys_user>().Any(x => x.suAccountNum == user.suAccountNum && x.suPwd == user.suPwd);
            return result;
        }
        /// <summary>
        /// 获取用户信息
        /// </summary>
        /// <returns></returns>
        public List<UserInfo> GetUsers()
        {
            List<UserInfo> users = new List<UserInfo>();

            var list = Db.Queryable<sys_user>()
                .LeftJoin<sys_role>((user, role) => user.suSRID == role.ID)
                .Select((user, role) => new {
                    user,
                    role.srName
                });
            list.ForEach(user =>
            {
                users.Add(new UserInfo
                {
                    suAccountNum = user.user.suAccountNum,  
                    srName= user.srName,
                    ID= user.user.ID,
                    suBriefIntroduction = user.user.suBriefIntroduction,
                    suName = user.user.suName,
                    suCardNum = user.user.suCardNum
                    
                });
            });
            return users;
        } 
        /// <summary>
        /// 根据账号获取用户信息
        /// </summary>
        /// <param name="accountNum"></param>
        /// <returns></returns>
        public sys_user GetUser_AccountNum(string accountNum)
        {
            return Db.Queryable<sys_user>().First(x => x.suAccountNum == accountNum);
        }
        public sys_user GetUser_suCardNum(string suCardNum)
        {
            return Db.Queryable<sys_user>().First(x => x.suCardNum == suCardNum);
        }
        /// <summary>
        /// 添加用户
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        public bool AddUser(sys_user user)
        {
            return Db.Insertable(user).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 删除用户
        /// </summary>
        /// <param name="accountNum"></param>
        /// <returns></returns>
        public bool DeleteUser(string accountNum)
        {
            var str=accountNum.Split(',');
            if (str.Length > 1)
            {
                int num = 0;
                foreach (var item in str)
                {
                    num += Db.Deleteable<sys_user>().Where(x => x.suAccountNum == item).ExecuteCommand();
                }
                return num == str.Length;
            }
            return Db.Deleteable<sys_user>().Where(x => x.suAccountNum == accountNum).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 更新用户
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        public bool UpdateUser(sys_user user)
        {
            return Db.Updateable(user).Where(x => x.ID == user.ID).ExecuteCommand() > 0;
        }


        /// <summary>
        /// 获取角色信息
        /// </summary>
        /// <returns></returns>
        public List<sys_role> GetRoles()
        {
            return Db.Queryable<sys_role>().ToList();
        }
        public sys_role GetRole(string name)
        {
            return Db.Queryable<sys_role>().First(x => x.srName == name);
        }
        /// <summary>
        /// 添加角色
        /// </summary>
        /// <param name="role"></param>
        /// <returns></returns>
        public bool AddRole(sys_role role)
        {
            return Db.Insertable(role).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 删除角色
        /// </summary>
        /// <param name="id"></param>
        /// <returns></returns>
        public bool DeleteRole(int id)
        {
            return Db.Deleteable<sys_role>().Where(x => x.ID == id).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 更新角色
        /// </summary>
        /// <param name="role"></param>
        /// <returns></returns>
        public bool UpdateRole(sys_role role)
        {
            return Db.Updateable(role).Where(x => x.ID == role.ID).ExecuteCommand() > 0;
        }
    }
}
