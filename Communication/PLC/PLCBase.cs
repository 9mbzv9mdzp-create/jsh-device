using Communication.Configs;
using Communication.TCP;

namespace Communication.PLC
{
    /// <summary>
    /// 这里的作用是再分配
    /// </summary>
    public abstract class PLCBase : TCPBase
    {
        public PLCBase() { }
        public PLCBase(ConfigBase config) : base(config) { } 
    }

    public static class PLCConfigExtenstion
    {
        /// <summary>
        /// 快捷方式根据plc配置转换对应通信类
        /// </summary>
        /// <param name="plc"></param>
        /// <returns></returns>
        /// <exception cref="System.Exception"></exception>
        public static PLCBase GetPLC(this PLCConfig plc)
        {
            if(plc is SiemensConfig siemensConfig)
            {
                return new SiemensPLC(siemensConfig);
            }
            else if( plc is ModelbusConfig modelbusConfig)
            {
                return new SchneiderPLC(modelbusConfig);
            }
            else
            {
                throw new System.Exception($"未找到对应配置解析方式，或者为空,{nameof(plc)}");
            }
        }

    }
}
