using System.Collections;

namespace Communication
{
    /// <summary>
    /// 写入时的数据格式
    /// </summary>
    public class WriteFormat : ReadFormat
    {
        /// <summary>
        /// 单个地址写入的值
        /// </summary>
        public object Value { get; set; }
        /// <summary>
        ///  从起始地址<see cref="ReadFormat.Address"/>开始，并且<see cref="ReadFormat.Length"/>大于0，
        ///  以集合的长度进行写入
        ///  <para> 写入值的集合</para>
        /// </summary>
        public IList Values { get; set; }
    }
}
