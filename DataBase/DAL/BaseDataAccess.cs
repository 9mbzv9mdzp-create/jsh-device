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
    }
}
