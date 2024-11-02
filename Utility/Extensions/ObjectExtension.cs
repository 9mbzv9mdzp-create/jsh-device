using Newtonsoft.Json;
using System;

namespace Utility.Extensions
{
    public static class ObjectExtension
    {
        public static T Clone<T>(this T obj) where T : new()
        {
            var str = JsonConvert.SerializeObject(obj);
            return JsonConvert.DeserializeObject<T>(str);
        }

        public static T Clone<T>(this T obj, Type targetType) where T : new()
        {
            var str = JsonConvert.SerializeObject(obj);
            return (T)JsonConvert.DeserializeObject(str, targetType);
        }

        public static T CastTo<T>(this object value, T defaultValue)
        {
            Type typeFromHandle = typeof(T);
            object obj;
            try
            {
                obj = (typeFromHandle.IsEnum ? Enum.Parse(typeFromHandle, value.ToString()) : Convert.ChangeType(value, typeFromHandle));
            }
            catch
            {
                obj = defaultValue;
            }

            return (T)obj;
        }

        public static string GetBoolString(this bool value)
        {
            return value ? "成功！" : "失败！";
        }
    }
    public static class StringExtension
    {
        /// <summary>
        /// 去除字符串中的非数字，转换成整型
        /// </summary>
        /// <param name="str"></param>
        /// <returns></returns>
        public static int ToIntNotNumber(this string str)
        {
            if (string.IsNullOrWhiteSpace(str)) return 0;
            var text = System.Text.RegularExpressions.Regex.Replace(str, @"[^\d]*", "");
            if (int.TryParse(text, out int result))
                return result;
            else
                return 0; 
        }
    }
}
