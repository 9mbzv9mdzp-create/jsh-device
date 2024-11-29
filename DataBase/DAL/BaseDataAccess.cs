using Communication.Configs;
using DataBase.Core;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using SqlSugar;

namespace DataBase.DAL
{ 
    public class BaseDataAccess : GetDBBase 
    {
        public BaseDataAccess(DBConfig config) : base(config)
        {

        }

        public List<wcs_device_config_detail> GetDeviceConfigDetails()
        {
            return Db.Queryable<wcs_device_config_detail>().ToList();
        }

        public List<wcs_ocv_meter> GetMeters()
        {
            return Db.Queryable<wcs_ocv_meter>().ToList();
        }
        /// <summary>
        /// 根据设备编号更新对应的键值对配置 
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="deviceId"></param>
        /// <param name="target"></param>
        /// <returns></returns>
        public T UpdateKeyValueConfigs<T>(int deviceId, T target = null) where T : class, new()
        {
            Type type = typeof(T);
            if(target == null)
            {
                target = new T();
            } 

            List<wcs_key_value_config> keyValues = new List<wcs_key_value_config>();
            foreach (var property in type.GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.DeclaredOnly))
            {
                keyValues.Add(new wcs_key_value_config()
                {
                    DeviceId = deviceId,
                    ConfigKey = property.Name,
                    ConfigValue = property.GetValue(target)?.ToString()
                });
            }
             
            Db.Storageable(keyValues)
              .WhereColumns(a => new { a.DeviceId, a.ConfigKey }) // 指定唯一键
              .ExecuteCommand();
            return target;
        }
        /// <summary>
        /// 根据设备编号获取对应的配置信息
        /// <para>如果数据不存在的情况 会自动添加</para>
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="EquipmentId"></param>
        /// <returns></returns>
        public T GetKeyValueConfigs<T>(int EquipmentId) where T : class, new()
        {
            //查询配置
            var value = Db.Queryable<wcs_key_value_config>()
                          .Where(it => it.DeviceId == EquipmentId)
                          .ToList();

            Type type = typeof(T);
            var target = new T();

            if (value.Count == 0)
            {
                return UpdateKeyValueConfigs(EquipmentId, target);
            }

            // 获取转换
            foreach (var property in type.GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.DeclaredOnly))
            {
                var keyValue = value.FirstOrDefault(a => a.ConfigKey == property.Name);
                if (keyValue == null) continue;
                //这里类型不对 会抛出异常
                property.SetValue(
                    target, property.PropertyType.IsEnum ?
                    Enum.Parse(property.PropertyType, keyValue.ConfigValue ?? "0") :
                    Convert.ChangeType(keyValue.ConfigValue, property.PropertyType));

            }

            return target;
        }

        public bool InsertUploadOutput(string switchTime)
        {
            var startTime = DateTime.Parse($"{DateTime.Now.ToString("yyyy-MM-dd")} {switchTime}").Subtract(TimeSpan.FromHours(12)).ToString("yyyy-MM-dd HH:mm:ss");
            var endTime = DateTime.Parse($"{DateTime.Now.ToString("yyyy-MM-dd")} {switchTime}").ToString("yyyy-MM-dd HH:mm:ss");
            return Db.Insertable(new sys_uploadoutput_status()
            {
                StartTime = startTime,
                EndTime = endTime,
                UploadStatus = 0
            }).ExecuteCommand() > 0;
        }

        public List<sys_uploadoutput_status> GetSysUploadStatus()
        {
            return Db.Queryable<sys_uploadoutput_status>().Where(a => a.UploadStatus == 0)
               .OrderByDescending(a => a.ID).ToList();
        }
        public int UpdataLoadOutputStatus(int id, int status)
        {
            return Db.Updateable<sys_uploadoutput_status>()
                .SetColumns(it => it.UploadStatus == status) // 更新 Status 列
             .Where(it => it.ID == id)             // 根据 Id 条件
             .ExecuteCommand();                    // 执行更新操作
        }

        public List<wcs_screen_config> GetScreenConfig()
        {
            return Db.Queryable<wcs_screen_config>().ToList();
        }
    }
}
