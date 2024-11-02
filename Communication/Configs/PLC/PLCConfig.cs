using Communication.DataAnnotations;

namespace Communication.Configs
{
 
    public abstract class PLCConfig : TCPConfig
    {
        [NickName("起始地址")]
        public string ReadStart { get; set; }
        [NickName("读取长度")]
        public ushort ReadLenght { get; set; }
        [NickName("写入后读取检查","开启后每次写入都会读取一边写入地址进行检查，如果值不一致重复写入,增强交互稳定，额外使用性能")]
        public bool CheckWrite { get; set; }
        [NickName("重复写入次数", "启用写入后读取检查值不一致时，重复写入次数上限，达到上限后检查依旧失败，则返回写入失败")]
        public int RewriteCount { get; set; } = 3;
    }

     
}
