using S7.Net;
using System;
using System.Text;
using Utility.Extensions;

namespace Communication.PLC
{

    internal struct DBAddress
    {
        public bool success;
        public int dbNumber;
        public int address;
        public int bitNumber;
        public string msg;

        public void Init()
        {
            success = false;
            dbNumber = 0;
            address = 0;
            bitNumber = -1;
            msg = "未解析！";
        }
    }
    public static class S7Extend
    {
        #region 读取
        /// <summary>
        /// 读取布尔类型,
        /// 目前支持地址例： DB30.0.0  和V5000.0
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">目前支持地址例： DB30.0.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<bool> ReadBool(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<bool>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Bit, 1, (byte)(da.bitNumber == -1 ? 0 : da.bitNumber)) ?? false;
            return new Result<bool>() { Content = (bool)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取布尔类型,目前支持地址例： DB30.0.0  和V5000.0,
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0.0  和V5000.0</param>
        /// <param name="length">读取的总长度</param>
        /// <returns></returns>
        public static Result<bool[]> ReadBool(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<bool[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Bit, length, (byte)(da.bitNumber == -1 ? 0 : da.bitNumber));
            var result = GetArrayByLength<bool>(value, length);
            return new Result<bool[]>() { Content = result, IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", result)}`" };

        }

        /// <summary>
        /// 读取Word数值,目前支持地址例： DB30.0  和V5000.0
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<short> ReadInt16(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<short>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Word, 1) ?? (short)0;
            return new Result<short>() { Content = (short)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取Word数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<short[]> ReadInt16(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<short[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Word, length);
            return new Result<short[]>() { Content = GetArrayByLength<short>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        /// <summary>
        /// 读取无符号Word数值,目前支持地址例： DB30.0  和V5000.0（大于32767时不再被解释为负数）
        /// </summary>
        public static Result<ushort> ReadUInt16(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<ushort>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Word, 1) ?? (short)0;
            return new Result<ushort>() { Content = unchecked((ushort)(short)value), IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取无符号Word数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        public static Result<ushort[]> ReadUInt16(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<ushort[]>() { IsSuccess = false, Message = da.msg };
            }
            var shorts = GetArrayByLength<short>(plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Word, length), length);
            var result = new ushort[shorts.Length];
            for (int i = 0; i < shorts.Length; i++)
            {
                result[i] = unchecked((ushort)shorts[i]);
            }
            return new Result<ushort[]>() { Content = result, IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", result)}`" };

        }

        /// <summary>
        /// 读取DWord数值数组,目前支持地址例： DB30.0  和V5000.0
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<int> ReadInt32(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<int>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DWord, 1) ?? 0;
            return new Result<int>() { Content = (int)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取DWord数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<int[]> ReadInt32(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<int[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DWord, length);
            return new Result<int[]>() { Content = GetArrayByLength<int>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        /// <summary>
        /// 读取无符号DWord数值,目前支持地址例： DB30.0  和V5000.0（大于2147483647时不再被解释为负数）
        /// </summary>
        public static Result<uint> ReadUInt32(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<uint>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DWord, 1) ?? 0;
            return new Result<uint>() { Content = unchecked((uint)(int)value), IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取无符号DWord数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        public static Result<uint[]> ReadUInt32(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<uint[]>() { IsSuccess = false, Message = da.msg };
            }
            var ints = GetArrayByLength<int>(plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DWord, length), length);
            var result = new uint[ints.Length];
            for (int i = 0; i < ints.Length; i++)
            {
                result[i] = unchecked((uint)ints[i]);
            }
            return new Result<uint[]>() { Content = result, IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", result)}`" };

        }

        /// <summary>
        /// 读取Byte数值数组,目前支持地址例： DB30.0  和V5000.0，
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<byte> ReadByte(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<byte>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Byte, 1) ?? (byte)0;
            return new Result<byte>() { Content = (byte)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取Byte数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<byte[]> ReadByte(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<byte[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Byte, length);
            return new Result<byte[]>() { Content = GetArrayByLength<byte>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        /// <summary>
        /// 读取S7String数值数组,目前支持地址例： DB30.0  和V5000.0，
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<string> ReadString(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<string>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.S7String, 1) ?? string.Empty;
            return new Result<string>() { Content = (string)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取S7String数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<string[]> ReadString(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<string[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.S7String, length);
            return new Result<string[]>() { Content = GetArrayByLength<string>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        /// <summary>
        /// 读取DInt(64位有符号)数值,目前支持地址例： DB30.0  和V5000.0，
        /// 注意：S7-200/200Smart 不支持64位数据类型，请使用Int32
        /// </summary>
        public static Result<long> ReadInt64(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<long>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DInt, 1) ?? 0L;
            return new Result<long>() { Content = (long)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取DInt(64位有符号)数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        public static Result<long[]> ReadInt64(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<long[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DInt, length);
            return new Result<long[]>() { Content = GetArrayByLength<long>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        /// <summary>
        /// 读取DInt(64位无符号)数值,目前支持地址例： DB30.0  和V5000.0
        /// </summary>
        public static Result<ulong> ReadUInt64(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<ulong>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DInt, 1) ?? 0L;
            return new Result<ulong>() { Content = unchecked((ulong)(long)value), IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        /// <summary>
        /// 读取DInt(64位无符号)数值数组,目前支持地址例： DB30.0  和V5000.0，根据长度往下顺延进行读取
        /// </summary>
        public static Result<ulong[]> ReadUInt64(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<ulong[]>() { IsSuccess = false, Message = da.msg };
            }
            var longs = GetArrayByLength<long>(plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.DInt, length), length);
            var result = new ulong[longs.Length];
            for (int i = 0; i < longs.Length; i++)
            {
                result[i] = unchecked((ulong)longs[i]);
            }
            return new Result<ulong[]>() { Content = result, IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", result)}`" };

        }

        /// <summary>
        /// 读取Real数值数组,目前支持地址例： DB30.0  和V5000.0，
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<float> ReadFloat(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<float>() { IsSuccess = false, Message = da.msg };
            }
            object value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Real, 1) ?? 0f;
            return new Result<float>() { Content = (float)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        public static Result<float[]> ReadFloat(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<float[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.Real, length);
            return new Result<float[]>() { Content = GetArrayByLength<float>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        /// <summary>
        /// 读取LReal数值数组,目前支持地址例： DB30.0  和V5000.0，
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例： DB30.0  和V5000.0</param>
        /// <returns></returns>
        public static Result<double> ReadDouble(this Plc plc, string address)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<double>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.LReal, 1) ?? 0d;
            return new Result<double>() { Content = (double)value, IsSuccess = true, Message = $"读取`{address}`成功:`{value}`" };

        }
        public static Result<double[]> ReadDouble(this Plc plc, string address, int length)
        {

            var da = GetDb(address);
            if (!da.success)
            {
                return new Result<double[]>() { IsSuccess = false, Message = da.msg };
            }
            var value = plc.Read(DataType.DataBlock, da.dbNumber, da.address, VarType.LReal, length);
            return new Result<double[]>() { Content = GetArrayByLength<double>(value, length), IsSuccess = true, Message = $"读取`{address}`成功:`{string.Join(",", value)}`" };

        }

        #endregion
        #region 写入

        /// <summary>
        /// 写入单个值；如果地址带有位（例：DB30.0.0 V7000.0），会自动将写入的值转换为bool->[1为true|0为false],同时也支持true和false
        /// </summary>
        /// <returns></returns>
        public static Result Write<T>(this Plc plc, string address, T value)
        {
            if (value == null)
                return Result.Fail("写入数据为空");

            var da = GetDb(address);
            if (!da.success)
                return Result.Fail(da.msg);

            object writeValue = value;

            if (da.bitNumber != -1)
            {
                writeValue = ConvertToBool(value);
            }
            return WriteInternal(plc, address, writeValue, value.ToString());
        }
        /// <summary>
        /// 写入数组，按照地址顺延，数组长度写入；如果地址带有位（例：DB30.0.0 V7000.0），会自动将写入的值转换为bool->[1为true|0为false],同时也支持true和false
        /// </summary>
        public static Result Write<T>(this Plc plc, string address, T[] values)
        {
            if (values == null || values.Length == 0)
                return Result.Fail("写入数据为空");

            var da = GetDb(address);
            if (!da.success)
                return Result.Fail(da.msg);

            object writeValue = values;
            if (da.bitNumber != -1)
            {
                var boolValues = new bool[values.Length];
                for (int i = 0; i < values.Length; i++)
                {
                    boolValues[i] = ConvertToBool(values[i]);
                }
                writeValue = boolValues;
            }

            return WriteInternal(plc, address, writeValue, string.Join(",", values));
        }

        private static Result WriteInternal(Plc plc, string address, object writeValue, string displayValue)
        {
            if (plc == null)
                return Result.Fail("PLC 实例为空");

            if (string.IsNullOrWhiteSpace(address))
                return Result.Fail("地址为空");

            try
            {
                var da = GetDb(address);
                if (!da.success)
                    return Result.Fail(da.msg);

                plc.Write(DataType.DataBlock, da.dbNumber, da.address, writeValue, da.bitNumber);
                return Result.Success($"写入成功：{address} -> [{displayValue}]");
            }
            catch (PlcException plcex)
            {
                if (plcex.Message.Contains("not connected"))
                {
                    return Result.Fail(
                        $"PLC连接异常：请检查PLC CPU型号 {plc.CPU}_{plcex.Message}"
                    );
                }
                return Result.Fail($"PLC连接异常：{plcex.Message}");
            }
        }

        /// <summary>
        /// 以 GB2312(代码页936) 编码写入 S7 String[n] 格式字符串，适配 S7-1200/1500 中文 PLC。
        /// <para>帧格式：[最大长度 maxLength][实际已用长度][GB2312字节数据]，尾部补0x00；
        /// PLC 侧需声明 String[maxLength]，两者必须一致</para>
        /// </summary>
        /// <param name="plc"></param>
        /// <param name="address">地址例：DB30.0</param>
        /// <param name="value">要写入的字符串（中文按 GB2312 编码，一个汉字2字节）</param>
        /// <param name="maxLength">PLC 侧 String[n] 的 n（字节数，不是字符数）</param>
        public static Result WriteStringGb2312(this Plc plc, string address, string value, int maxLength)
        {
            if (maxLength <= 0)
            {
                return Result.Fail("maxLength 必须大于0，且与PLC侧String[n]的n一致");
            }
            if (plc == null)
            {
                return Result.Fail("PLC 实例为空");
            }
            var da = GetDb(address);
            if (!da.success)
            {
                return Result.Fail(da.msg);
            }

            try
            {
                value = value ?? string.Empty;
                // 组 S7 String 帧并以字节数组写入（不走 S7.Net 的 S7String 编码，避免中文被转成 ASCII 丢码）
                var buffer = BuildS7StringGb2312Bytes(value, maxLength);
                plc.Write(DataType.DataBlock, da.dbNumber, da.address, buffer);
                return Result.Success($"写入GB2312字符串成功:{address} -> [{value}]({buffer[1]}字节,最大{maxLength})");
            }
            catch (PlcException plcex)
            {
                if (plcex.Message.Contains("not connected"))
                {
                    return Result.Fail($"PLC连接异常：请检查PLC CPU型号 {plc.CPU}_{plcex.Message}");
                }
                return Result.Fail($"PLC连接异常：{plcex.Message}");
            }
            catch (Exception ex)
            {
                return Result.Fail($"写入GB2312字符串异常:{ex.Message}");
            }
        }

        /// <summary>
        /// 组 S7 String[n] 帧：[最大长度][实际已用长度][GB2312字节数据]，尾部补0x00。
        /// 公开供上层（SiemensPLC）组帧后自行写入/回读校验
        /// </summary>
        /// <param name="value">字符串</param>
        /// <param name="maxLength">PLC 侧 String[n] 的 n（字节数）</param>
        public static byte[] BuildS7StringGb2312Bytes(string value, int maxLength)
        {
            value = value ?? string.Empty;
            // GB2312 编码：中文1字=2字节
            byte[] bytes = Encoding.GetEncoding("GB2312").GetBytes(value);
            if (bytes.Length > maxLength)
            {
                // 按字节截断，防止越界；超长时可能切断汉字，调用方需控制长度
                Array.Resize(ref bytes, maxLength);
            }

            var buffer = new byte[2 + maxLength];
            buffer[0] = (byte)maxLength;
            buffer[1] = (byte)bytes.Length;
            Array.Copy(bytes, 0, buffer, 2, bytes.Length);
            return buffer;
        }

        #endregion
        /// <summary>
        /// 解析S7地址，支持 DB30.0 / DB30.0.0(位) / V5000 / V5000.0(位) / VW5000
        /// </summary>
        private static DBAddress GetDb(string input)
        {
            DBAddress result = new DBAddress();
            result.Init();

            if (string.IsNullOrEmpty(input) || input.Length < 2)
            {
                result.msg = $"传入错误的地址`{input}`";
                return result;
            }

            try
            {
                switch (input.Substring(0, 2))
                {
                    case "DB":
                        //DB30.0
                        var dbStr = input.Split('.');
                        if (dbStr.Length < 2)
                        {
                            result.msg = $"传入错误的地址`{input}`";
                            return result;
                        }

                        if (!int.TryParse(dbStr[0].Substring(2), out result.dbNumber) ||
                            !int.TryParse(dbStr[1], out result.address))
                        {
                            result.msg = $"传入错误的地址`{input}`";
                            return result;
                        }
                        //DB2.0.0
                        if (dbStr.Length > 2)
                        {
                            if (!int.TryParse(dbStr[2], out result.bitNumber) || result.bitNumber < 0 || result.bitNumber > 7)
                            {
                                result.msg = $"`{input}`位号必须是0-7";
                                return result;
                            }
                        }
                        result.success = true;
                        result.msg = $"解析地址成功`{input}`";
                        return result;
                    case "VW":
                        return Get200SmartDB(input);
                    default:
                        if (input[0] == 'V' || input[0] == 'v')
                        {
                            return Get200SmartDB(input);
                        }
                        result.msg = $"`{input}`不支持的地址！";
                        return result;
                }
            }
            catch (Exception ex)
            {
                result.msg = $"解析地址`{input}`异常:{ex.Message}";
                return result;
            }
        }
        private static DBAddress Get200SmartDB(string input)
        {
            DBAddress result = new DBAddress();
            result.Init();

            var strs = input.Split('.');
            if (strs.Length > 1)
            {
                result.address = strs[0].ToIntNotNumber();
                if (!int.TryParse(strs[1], out result.bitNumber) || result.bitNumber < 0 || result.bitNumber > 7)
                {
                    result.msg = $"`{input}`位号必须是0-7";
                    return result;
                }
            }
            else
            {
                result.address = input.ToIntNotNumber();
            }
            result.dbNumber = 1;//200 smart 的起始DB映射就是1

            result.success = true;
            result.msg = $"地址解析成功`{input}`";
            return result;
        }

        private static bool ConvertToBool<T>(T value)
        {
            if (value == null)
                return false;

            if (value is bool b)
                return b;

            if (value is int i)
                return i != 0;

            if (value is short s)
                return s != 0;

            if (value is byte by)
                return by != 0;

            if (value is string str)
                return str == "1" || str.Equals("true", StringComparison.OrdinalIgnoreCase);

            try
            {
                return Convert.ToBoolean(value);
            }
            catch
            {
                return false;
            }
        }
        /// <summary>
        /// 将S7.Net返回值转换为目标类型数组。
        /// S7.Net 多值读取返回的是 object[]，不能直接强转 T[]，必须逐元素拆箱
        /// </summary>
        private static T[] GetArrayByLength<T>(object value, int length)
        {
            if (length <= 0) { length = 1; }
            if (value == null) return new T[length];
            if (value.GetType().IsArray)
            {
                var arr = (Array)value;
                var result = new T[arr.Length];
                for (int i = 0; i < arr.Length; i++)
                {
                    result[i] = arr.GetValue(i) == null ? default(T) : (T)arr.GetValue(i);
                }
                return result;
            }
            return new T[1] { (T)value };
        }

    }
}
