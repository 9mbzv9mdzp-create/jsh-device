using Communication.DataAnnotations;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO.Ports;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class SerialConfig : ConfigBase
    {
        /// <summary>
        /// 串口的名称
        /// </summary>  
        public string PortName { get; set; }
        /// <summary>
        /// COM口的名称
        /// </summary>  
        [LDisplayName("COM口")]
        [Serial]
        public string COMNmae { get; set; }
        /// <summary>
        /// 奇偶位校验
        /// </summary>
        [LDisplayName("奇偶位校验")]
        public Parity Parity { get; set; } = Parity.None;

        /// <summary>
        /// 停止位
        /// </summary>
        [LDisplayName("停止位")]
        public StopBits StopBits { get; set; }=  StopBits.One;

        /// <summary>
        /// 写入超时时间
        /// </summary>
        [LDisplayName("写入超时时间")]
        public int WriteTimeout { get; set; } = 1000;
        /// <summary>
        /// 读取超时时间
        /// </summary>
        [LDisplayName("读取超时时间")]
        public int ReadTimeout { get; set; } = 1000;

        /// <summary>
        /// 波特率
        /// </summary>  
        [LDisplayName("波特率")]
        public int BaudRate { get; set; } = 9600;

        /// <summary>
        /// 1使用 ReadLine,一直读取到输入缓冲区中的,读取串口缓冲区中的一行数据，直到遇到换行符（默认是 \n 或 NewLine 设置的值）为止。如果没有接收到换行符，阻塞线程等待直到数据到达。
        /// <para>2使用 ReadExisting,读取串口缓冲区中所有可用的数据，并立即返回，而不会等待额外的数据到达。它不会阻塞，适合在非阻塞读取的情况下使用。</para>
        /// </summary>
        [LDescription("1使用 ReadLine,一直读取到输入缓冲区中的,读取串口缓冲区中的一行数据，直到遇到换行符（默认是 \\n 或 NewLine 设置的值）为止。如果没有接收到换行符，阻塞线程等待直到数据到达。\n" +
            "2使用 ReadExisting,读取串口缓冲区中所有可用的数据，并立即返回，而不会等待额外的数据到达。它不会阻塞，适合在非阻塞读取的情况下使用。")]
        [LDisplayName("读取方式")]
        public int ReadType { get; set; } = 1;

        /// <summary>
        /// 1.使用 Write();
        /// <para>2.使用 WriteLine()</para>
        /// </summary>
        [LDisplayName("写入方式")]
        [LDescription("1.使用 Write();\n 2.使用 WriteLine()")]
        public int WriteType { get; set; } = 1;
    }
}
