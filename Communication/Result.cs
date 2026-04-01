using System;
using Utility.Event;

namespace Communication
{
   
    public class Result
    {
        /// <summary>
        /// 操作是否成功
        /// </summary>
        public bool IsSuccess { get; set; }
        /// <summary>
        /// 信息
        /// </summary>
        public string Message { get; set; }
        /// <summary>
        /// 错误码
        /// <see cref="Communication.ErrorCode"/>
        /// </summary>
        public int ErrorCode { get; set; } = Communication.ErrorCode.SUCCESS;

        internal static Result Fail(string v)
        =>new Result() { IsSuccess = false, Message = v }; 
        internal static Result Success(string v)
        =>new Result() { IsSuccess = true, Message = v };
    }
    public static class ResultC
    {
        /// <summary>
        /// 获取泛型快速返回结果
        /// </summary> 
        public static Result<T> GetResult<T>(Result result, T  content) => new Result<T>() { Content = content, IsSuccess = result.IsSuccess, ErrorCode = result.ErrorCode, Message = result.Message };
    }
    public class Result<T> : Result
    { 
        public T  Content { get; set; }
       
    }
    /// <summary>
    /// 引用池版本
    /// </summary>
    /// <typeparam name="T"></typeparam>
    public class ResultP<T> : Result, IReference where T :class,new()
    {
        public T  Content { get; set; }
        public void Clear()
        {
            Content = null;
        }
    }

    public class Result<T,T1> : Result
    {
        public T  Content { get; set; }
        public T1  Content1 { get; set; }
    }

}

