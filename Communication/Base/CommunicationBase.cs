using Communication.Configs;
using Communication.DataAnnotations;
using Communication.Interface;
using Newtonsoft.Json;
using System;
using System.Net.NetworkInformation;
using System.Threading.Tasks;
using Utility;
using Utility.JConverter;

namespace Communication.Base
{
    /// <summary>
    /// 通信的基类
    /// <para>
    /// 所有的实现非超类（抽象类）都需要打上<see cref="DependOnAttribute"/>标签！表示这个通信类需要哪个配置来支持，
    /// <code>
    /// <para>
    /// 示例：其中ExampleConfig需继承于<see cref="ConfigBase"/></para>
    /// 
    /// [DependOn(typeof(ExampleConfig))]
    /// public class ExampleComm : CommunicationBase 
    /// {
    ///      //实现
    /// }
    ///     
    /// </code>
    /// </para>
    /// </summary>
    public abstract class CommunicationBase : IConnection
    {
        [JsonConverter(typeof(PolyConverter))]
        [Instance]
        [Button("测试连接", nameof(Connect))]
        public ConfigBase Config { get; set; }


        [Hide]
        public virtual string DeviceName { get => Config.DeviceName; }

        /// <summary>
        /// 当前是否处于连接状态
        /// </summary>
        public virtual bool IsConnected { get; }
        /// <summary>
        /// 当前是否处于连接状态,通过tryping方式
        /// </summary>
        public virtual bool IsConnectIp { get; }

        protected Ping ping = new Ping();
        /// <summary>
        /// 使用PropertyGrid控件进行可视化创建
        /// </summary>
        public CommunicationBase()
        {
            CreateConn();
        }
        /// <summary>
        /// 通过代码创建
        /// </summary> 
        /// <param name="config"></param>
        public CommunicationBase(ConfigBase config)
        {
            Config = config;
        }
        public abstract Result Connect();
        public abstract Result Disconnect();
        /// <summary>
        /// 读取信息
        /// </summary>
        /// <param name="fb">读取地址/结果</param>
        /// <returns></returns>
        public abstract ResultFormat Read(ReadFormat fb);
        public virtual string Read() => string.Empty;
        public virtual string Read(string cmd)=>string.Empty;
        /// <summary>
        /// 写入信息
        /// </summary>
        /// <param name="wf">写入内容/指令</param>
        /// <returns></returns>
        public abstract Result Write(WriteFormat wf);
        public virtual Result Write(string cmd) => new Result();

        /// <summary>
        /// 异步读取
        /// </summary>
        /// <param name="fb"></param>
        /// <returns></returns>
        public virtual async Task<ResultFormat> ReadAsync(ReadFormat fb = null)
        => await new Task<ResultFormat>(() => new ResultFormat() { ErrorCode = 1, Message = "未实现此方法" });

        protected virtual bool TryPing() => false;

        protected Result GetReuslt(string msg, bool isSuccess = true)
        {
            return new Result()
            {
                Message = $"{DeviceName}.{msg}",
                IsSuccess = isSuccess
            };
        }


        //-------------私有方法-------------

        //使用可视化控件时才有用
        private void CreateConn()
        {
            object[] objAttrs = GetType().GetCustomAttributes(typeof(DependOnAttribute), true);
            foreach (var att in objAttrs)
            {
                if (att is DependOnAttribute depend)
                {
                    //创建配置
                    Config = Activator.CreateInstance(depend.Type1) as ConfigBase;
                }
            }
            if (objAttrs.Length == 0)
            {

                throw new Exception($"'{GetType().FullName}'未找到依赖于标签,创建连接配置和读取配置失败!");

            }
        }



    }
}
