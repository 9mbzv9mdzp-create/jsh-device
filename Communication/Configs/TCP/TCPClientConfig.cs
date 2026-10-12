 
using System.ComponentModel;

namespace Communication.Configs
{
    public class TCPClientConfig : TCPConfig
    {
        [LDisplayName("缓冲区大小")]
        public int BufferSize { get; set; } = 2048;
        [LDisplayName("发送超时时间")]
        public int SendTimeOut { get; set; } = 1000;
        [LDisplayName("自动追加结尾符")]
        [LDescription("开启后每次发送在末尾自动追加结尾符，结尾符类型见[发送结尾符]配置")]
        public bool AutoLinefeed { get; set; } = false;
        [LDisplayName("发送结尾符")]
        [LDescription("LF=换行符\\n(0x0A)；CR=回车符\\r(0x0D)；CRLF=回车+换行\\r\\n(0x0D 0x0A)；需配合[自动追加结尾符]开启")]
        public LineEnding LineEnding { get; set; } = LineEnding.LF;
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

    /// <summary>
    /// 发送时追加到报文末尾的结尾符
    /// <para>0x0A = 换行符 \n</para>
    /// <para>0x0D = 回车符 \r</para>
    /// </summary>
    public enum LineEnding
    {
        LF,
        CR,
        CRLF,
    }
}
