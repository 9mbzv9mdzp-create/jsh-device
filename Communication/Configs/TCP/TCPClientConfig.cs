 
using System.ComponentModel;

namespace Communication.Configs
{
    public class TCPClientConfig : TCPConfig
    {
        public int BufferSize { get; set; } = 2048;
        public int SendTimeOut { get; set; } = 1000;
        [DisplayName("自动换行")] 
        public bool AutoLinefeed { get; set; } = true;
        
        [DisplayName("编码/解码格式")]
        public EncodingType EncodingType { get; set; } = EncodingType.UTF8; 
    }

    public enum EncodingType
    {
        ASCII,
        Default,
        UTF8,
    }
}
