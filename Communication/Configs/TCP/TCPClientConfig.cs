using Communication.DataAnnotations;

namespace Communication.Configs
{
    public class TCPClientConfig : TCPConfig
    {
        public int BufferSize { get; set; } = 1024;
        public int SendTimeOut { get; set; } = 1000; 
        [NickName("编码/解码格式")]
        public EncodingType EncodingType { get; set; } = EncodingType.UTF8; 
    }

    public enum EncodingType
    {
        ASCII,
        Default,
        UTF8,
    }
}
