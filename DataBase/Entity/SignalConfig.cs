using SqlSugar;

namespace DataBase.Entity
{
    /// <summary>
    /// PLC DB 块信号点配置表（CodeFirst 自动建表）
    /// <para>通过数据库配置 DB 块信号：DB 块号、偏移、类型、方向、关联 UI 信号点</para>
    /// <para>方向：1=PC→PLC（上位机写入），2=PLC→PC（PLC 反馈）</para>
    /// </summary>
    [SugarTable("signal_config")]
    public class SignalConfig
    {
        /// <summary>配置ID（主键，自增）</summary>
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }

        /// <summary>设备标识（如 OCV / BreakRobot，用于按设备过滤）</summary>
        public string DeviceName { get; set; }

        /// <summary>方向：1=PC→PLC，2=PLC→PC</summary>
        public int Direction { get; set; } = 2;

        /// <summary>信号名称</summary>
        public string SignalName { get; set; }

        /// <summary>关联 UI 信号点 SignalItem.Id（可选，用于同步界面显示）</summary>
        public int SignalItemId { get; set; }

        /// <summary>DB 块号</summary>
        public int DbNumber { get; set; }

        /// <summary>字节偏移（DB 块内，从 0 开始）</summary>
        public int ByteOffset { get; set; }

        /// <summary>位偏移（仅 Boolean 类型有效，0~7；-1 表示整字节）</summary>
        public int BitOffset { get; set; } = -1;

        /// <summary>数据类型（对应 Communication.AddressType 枚举数值：Boolean=3, Byte=6, Int16=7, UInt16=8, Int32=9, UInt32=10, Int64=11, UInt64=12, Single=13, Double=14, String=18）</summary>
        public int DataType { get; set; } = 7;

        /// <summary>数组长度（&gt;1 表示数组信号）</summary>
        public int Length { get; set; } = 1;

        /// <summary>显示单位（可选）</summary>
        public string Unit { get; set; }

        /// <summary>是否启用</summary>
        public bool Enabled { get; set; } = true;

        /// <summary>备注</summary>
        public string Remark { get; set; }
    }
}
