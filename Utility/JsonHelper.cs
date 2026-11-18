using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;
using System;
using System.Collections.Generic;
using System.IO;
using static Utility.Utility;

namespace Utility
{
    /// <summary>
    /// 找不到文件异常
    /// </summary>
    public class CantFindFileException : Exception
    {
        public CantFindFileException(string info) : base(info)
        {

        }
    }
    public class JsonHelper
    {
        public static JsonSerializerSettings Setting = new JsonSerializerSettings
        {
            PreserveReferencesHandling = PreserveReferencesHandling.Objects,
            ReferenceLoopHandling = ReferenceLoopHandling.Ignore,
            ContractResolver = new DefaultContractResolver
            {
                NamingStrategy = new CamelCaseNamingStrategy()
            },
            TypeNameHandling = TypeNameHandling.All,
            Formatting = Formatting.Indented
        };
        /// <summary>
        /// 写入json
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="target"></param>
        /// <param name="path"></param>
        private static readonly object _writeLock = new object();
        //public static void WriteJson(object target, string path)
        //{
        //    if (target == null) return;
        //    var json = JsonConvert.SerializeObject(target, Formatting.Indented, Setting);
        //    lock (_writeLock)
        //    {
        //        string directory = Path.GetDirectoryName(path);
        //        if (!Directory.Exists(directory))
        //        {
        //            Directory.CreateDirectory(directory);
        //        }
        //        if (!File.Exists(path))
        //        {
        //            File.Create(path).Close();
        //        }
        //        // var snapshot = JsonConvert.DeserializeObject(JsonConvert.SerializeObject(target), target.GetType());
        //        //var json = JsonConvert.SerializeObject(snapshot, Formatting.Indented, Setting??new JsonSerializerSettings());


        //        File.WriteAllText(path, json);

        //    }

        //}
        public static void WriteJson(object target, string path)
        {
            lock (_writeLock)
            {
                string directory = Path.GetDirectoryName(path);
                if (!Directory.Exists(directory))
                {
                    Directory.CreateDirectory(directory);
                }
                if (!File.Exists(path))
                {
                    File.Create(path).Close();
                }

                // ================= 核心修改部分开始 =================
                string json = null;
                int maxRetries = 5; // 最多重试 5 次
                while (maxRetries > 0)
                {
                    try
                    {
                        // 尝试序列化对象
                        json = JsonConvert.SerializeObject(target, Formatting.Indented, Setting);
                        break; // 如果成功没有报错，直接跳出循环
                    }
                    catch (InvalidOperationException)
                    {
                        maxRetries--;
                        if (maxRetries == 0)
                        {
                            throw; // 如果重试了5次依然报错，则把异常抛出
                        }
                        // 等待 20 毫秒，让正在修改集合的后台线程完成操作
                        System.Threading.Thread.Sleep(20);
                    }
                }
                // ================= 核心修改部分结束 =================

                File.WriteAllText(path, json);
            }
        }
        public static bool CheckSameObject(object target, string path)
        {
            if (!File.Exists(path)) return false;
            string existingJson = File.ReadAllText(path);
            var newJson = JsonConvert.SerializeObject(target, Formatting.Indented, JsonHelper.Setting);
            return newJson == existingJson;

        }
        /// <summary>
        /// 读取一个json文件
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="path"></param>
        /// <param name="autoWrite">当路径文件不存在时,是否自动创建</param>
        /// <returns></returns>
        /// <exception cref="Exception"></exception>
        public static T ReadJson<T>(string path, bool autoWrite = true)
        {

            if (!File.Exists(path))
            {
                if (!autoWrite)
                {
                    throw new Exception($"未找到对应路径文件,path'{path}'");
                }
                else
                {
                    var type = GetCollectionElementType(typeof(T));
                    if (type != null)
                    {
                        var obj = new List<T>();
                        WriteJson(obj, path);
                    }
                    else
                    {
                        T target = Activator.CreateInstance<T>();
                        WriteJson(target, path);
                    }
                }
            }
            var txt = File.ReadAllText(path);
            if (string.IsNullOrEmpty(txt))
            {
                var type = GetCollectionElementType(typeof(T));
                if (type != null)
                {
                    var obj = new List<T>();
                    WriteJson(obj, path);
                }
                else
                {
                    T target = Activator.CreateInstance<T>();
                    WriteJson(target, path);
                }
                txt = File.ReadAllText(path);
            }
            var json = JsonConvert.DeserializeObject<T>(txt, Setting);
            return json;
        }

        public static object ReadJson(string path, Type type, bool autoWrite = true)
        {
            if (!File.Exists(path))
            {
                if (!autoWrite)
                {
                    throw new Exception($"未找到对应路径文件,path'{path}'");
                }
                else
                {
                    // 判断是否为集合类型
                    var elementType = GetCollectionElementType(type);
                    if (elementType != null)
                    {
                        // 创建空List
                        var listType = typeof(List<>).MakeGenericType(elementType);
                        var obj = Activator.CreateInstance(listType);
                        WriteJson(obj, path);
                    }
                    else
                    {
                        // 创建实例
                        var target = Activator.CreateInstance(type);
                        WriteJson(target, path);
                    }
                }
            }

            var txt = File.ReadAllText(path);
            var json = JsonConvert.DeserializeObject(txt, type, Setting);
            return json;
        }
        /// <summary>
        /// 判断该类型是否继承了<see cref="System.Collections.IList "/>
        /// </summary>
        /// <param name="type"></param>
        /// <returns></returns>
        /// <exception cref="ArgumentNullException"></exception>
        private static bool IsList(Type type)
        {
            if (null == type)
                throw new ArgumentNullException("type");

            if (typeof(System.Collections.IList).IsAssignableFrom(type))
                return true;
            foreach (var it in type.GetInterfaces())
                if (it.IsGenericType && typeof(IList<>) == it.GetGenericTypeDefinition())
                    return true;
            return false;
        }
        /// <summary>
        /// Retrieves the collection element type from this type
        /// </summary>
        /// <param name="type">The type to query</param>
        /// <returns>The element type of the collection or null if the type was not a collection
        /// </returns>
        public static Type GetCollectionElementType(Type type)
        {
            if (null == type)
                throw new ArgumentNullException("type");

            // first try the generic way
            // this is easy, just query the IEnumerable<T> interface for its generic parameter
            var etype = typeof(IEnumerable<>);
            foreach (var bt in type.GetInterfaces())
                if (bt.IsGenericType && bt.GetGenericTypeDefinition() == etype)
                    return bt.GetGenericArguments()[0];

            // now try the non-generic way

            // if it's a dictionary we always return DictionaryEntry
            if (typeof(System.Collections.IDictionary).IsAssignableFrom(type))
                return typeof(System.Collections.DictionaryEntry);

            // if it's a list we look for an Item property with an int index parameter
            // where the property type is anything but object
            if (typeof(System.Collections.IList).IsAssignableFrom(type))
            {
                foreach (var prop in type.GetProperties())
                {
                    if ("Item" == prop.Name && typeof(object) != prop.PropertyType)
                    {
                        var ipa = prop.GetIndexParameters();
                        if (1 == ipa.Length && typeof(int) == ipa[0].ParameterType)
                        {
                            return prop.PropertyType;
                        }
                    }
                }
            }

            // if it's a collection, we look for an Add() method whose parameter is 
            // anything but object
            if (typeof(System.Collections.ICollection).IsAssignableFrom(type))
            {
                foreach (var meth in type.GetMethods())
                {
                    if ("Add" == meth.Name)
                    {
                        var pa = meth.GetParameters();
                        if (1 == pa.Length && typeof(object) != pa[0].ParameterType)
                            return pa[0].ParameterType;
                    }
                }
            }
            if (typeof(System.Collections.IEnumerable).IsAssignableFrom(type))
                return typeof(object);
            return null;
        }
    }

    public class JsonHelper2
    {
        public JsonHelper2(string path)
        {
            this.path = path;
        }
        private readonly string path;
        /// <summary>
        /// 写入json
        /// </summary> 
        /// <param name="target"></param> 
        public void WriteJson(object target)
        {
            if (!File.Exists(path))
            {
                File.Create(path).Close();
            }
            File.WriteAllText(path, JsonConvert.SerializeObject(target, Formatting.Indented));
        }

        /// <summary>
        /// 读取一个json文件
        /// </summary> 
        /// <param name="autoWrite">当路径文件不存在时,是否自动创建</param>
        /// <returns></returns>
        /// <exception cref="CantFindFileException"></exception>
        public T ReadJson<T>(bool autoWrite = false)
        {
            return (T)ReadJson(typeof(T), autoWrite);
        }
        public object ReadJson(Type type, bool autoWrite = false)
        {
            if (!File.Exists(path))
            {
                if (!autoWrite)
                {
                    throw new CantFindFileException($"未找到对应路径文件,path'{path}'");
                }
                else
                {
                    var islist = Reflection.IsList(type);// GetCollectionElementType(typeof(T));
                    if (islist)
                    {

                        var obj = Activator.CreateInstance(typeof(List<>).MakeGenericType(new Type[] { type.GenericTypeArguments[0] }));
                        WriteJson(obj);
                    }
                    else
                    {
                        var target = Activator.CreateInstance(type);
                        WriteJson(target);
                    }
                }
            }
            var txt = File.ReadAllText(path);
            var json = JsonConvert.DeserializeObject(txt, type) ?? string.Empty;
            return json;
        }

    }
}
