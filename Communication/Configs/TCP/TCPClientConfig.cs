 
using System.ComponentModel;

namespace Communication.Configs
{
    public class TCPClientConfig : TCPConfig
    {
        [LDisplayName("缓冲区大小")]
        public int BufferSize { get; set; } = 2048;
        [LDisplayName("发送超时时间")]
        public int SendTimeOut { get; set; } = 1000;
        [LDisplayName("自动换行")] 
        public bool AutoLinefeed { get; set; } = false;
        [LDisplayName("使用回调")]
        [LDescription("使用回调的方式获取主机返回的信息")]
        public bool UseAsync { get; set; } = false;
        [LDisplayName("编码/解码格式")]
        public EncodingType EncodingType { get; set; } = EncodingType.UTF8; 
    }

    public enum EncodingType
    {
        ASCII,
        Default,
        UTF8,
    }
}
