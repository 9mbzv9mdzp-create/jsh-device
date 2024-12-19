using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class Response
    {
        public bool IsSuccess { get; set; }

        public string Message { get; set; } = string.Empty;

        public int ErrorCode { get; set; }
        public override string ToString()
        {
            return $"{(IsSuccess ? "成功" : "失败")},{Message}";
        }

        public static Response GetException(Exception ex)
            => new Response() { ErrorCode = 9999, Message = ex.Message, IsSuccess = false };
    }

    public class Response<T> : Response
    {
        public T  Result { get; set; }

        public override string ToString()
        {
            return $"{base.ToString()}\r{Result?.ToString()}";
        }
    }
}
