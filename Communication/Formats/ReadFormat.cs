namespace Communication
{ 
    /// <summary>
    /// 读取格式
    /// </summary>
    public class ReadFormat : Result
    {
        /// <summary>
        /// 通信地址
        /// <para>可以作为PLC读取/写入起始地址，使用<see cref="Length"/>设置读取长度</para>
        /// <para>可以是TCP/Serial发送的命令串</para>
        /// </summary>
        public string Address { get; set; }
        /// <summary>
        /// 长度 ,读取起始地址长度
        /// </summary>
        public ushort Length { get; set; } = 0;
        /// <summary>
        /// 读取/写入的类型
        /// </summary>
        public AddressType TypeCode { get; set; } = AddressType.Int16; 
    }

    public enum AddressType
    {
        Boolean = 3,
        Byte = 6,
        Int16 = 7,
        UInt16 = 8,
        Int32 = 9,
        UInt32 = 10,
        Int64 = 11,
        UInt64 = 12,
        Single = 13,
        Double = 14,
        String = 18
    }
}
