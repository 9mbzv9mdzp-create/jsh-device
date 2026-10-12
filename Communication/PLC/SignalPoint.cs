using System;

namespace Communication.PLC
{
    /// <summary>
    /// PLC 信号点定义（与数据库 SignalConfig 配置一一对应）
    /// <para>描述一个 DB 块内信号的读取地址与类型，供 <see cref="SignalMonitor"/> 事件驱动监控使用</para>
    /// </summary>
    public class SignalPoint
    {
        /// <summary>配置ID（数据库主键，0 表示未持久化）</summary>
        public int Id { get; set; }

        /// <summary>信号名称</summary>
        public string Name { get; set; }

        /// <summary>设备标识（如 OCV / BreakRobot，用于按设备过滤配置）</summary>
        public string DeviceName { get; set; }

        /// <summary>方向：1=PC→PLC，2=PLC→PC（与 SignalItem.SignalType 语义一致）</summary>
        public int Direction { get; set; } = 2;

        /// <summary>DB 块号</summary>
        public int DbNumber { get; set; }

        /// <summary>字节偏移（DB 块内，从 0 开始）</summary>
        public int ByteOffset { get; set; }

        /// <summary>位偏移（仅 Boolean 类型有效，0~7；-1 表示整字节/按字节值判断）</summary>
        public int BitOffset { get; set; } = -1;

        /// <summary>数据类型（对应 <see cref="AddressType"/>）</summary>
        public AddressType DataType { get; set; } = AddressType.Int16;

        /// <summary>数组长度（&gt;1 表示从 ByteOffset 开始连续读取的数组信号）</summary>
        public int Length { get; set; } = 1;

        /// <summary>关联 UI 信号点 SignalItem.Id（可选，用于同步界面显示）</summary>
        public int SignalItemId { get; set; }

        /// <summary>显示单位（可选）</summary>
        public string Unit { get; set; }

        /// <summary>上次读取值（监控器内部缓存，用于变化检测）</summary>
        public object LastValue { get; set; }

        /// <summary>
        /// 该信号占用 DB 块字节数（用于区间合并）
        /// <para>String 类型 S7 格式为 2 字节头 + 字符区</para>
        /// </summary>
        public int ByteSize
        {
            get
            {
                int size;
                switch (DataType)
                {
                    case AddressType.Boolean:
                    case AddressType.Byte: size = 1; break;
                    case AddressType.Int16:
                    case AddressType.UInt16: size = 2; break;
                    case AddressType.Int32:
                    case AddressType.UInt32:
                    case AddressType.Single: size = 4; break;
                    case AddressType.Int64:
                    case AddressType.UInt64:
                    case AddressType.Double: size = 8; break;
                    case AddressType.String: size = 2; break;
                    default: size = 2; break;
                }
                return DataType == AddressType.String ? size + Math.Max(1, Length) : size * Math.Max(1, Length);
            }
        }

        /// <summary>
        /// 单信号读取地址串（如 DB1.DBW0 / DB1.DBX0.3 / DB1.DBD0）
        /// </summary>
        public string Address
        {
            get
            {
                var addr = $"DB{DbNumber}.{ByteOffset}";
                if (DataType == AddressType.Boolean && BitOffset >= 0)
                {
                    addr = $"DB{DbNumber}.{ByteOffset}.{BitOffset}";
                }
                return addr;
            }
        }
    }
}
