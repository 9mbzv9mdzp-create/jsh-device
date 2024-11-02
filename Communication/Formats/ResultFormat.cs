using System.Collections;

namespace Communication
{
    /// <summary>
    /// 读取后返回的数据格式
    /// </summary>
    public class ResultFormat : Result
    {
        public ResultFormat() { }
        internal ResultFormat(Result result)
        {
            IsSuccess = result.IsSuccess;
            Message = result.Message;
            ErrorCode = result.ErrorCode;
        }
        /// <summary>
        /// 读取的返回值
        /// </summary>

        public object Result { get; internal set; }//这里会有 boxing 和 unboxing 的问题，如果有开销问题再优化。
        /// <summary>
        /// 长度<see cref="ReadFormat.Length"/>大于0后，结果以集合存放
        /// </summary>
        public IList Results { get; internal set; }

        /// <summary>
        /// 读取的类型
        /// </summary>
        public AddressType TypeCode { get;internal set; } = AddressType.UInt16;

    }
}
