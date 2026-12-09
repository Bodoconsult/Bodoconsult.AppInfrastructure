// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Security;

namespace Bodoconsult.App.Extensions;

/// <summary>
/// Extension methods for string class
/// </summary>
public static class StringExtensions
{
    /// <param name="data"></param>
    extension(string data)
    {
        /// <summary>
        /// Replace [0xXXX] tags in a string with a hex char. [0x1\ will be replaced with \u
        /// </summary>
        /// <returns></returns>
        public string ReplaceHexTag()
        {
            if (string.IsNullOrEmpty(data))
            {
                return string.Empty;
            }

            if (!data.Contains("[0x"))
            {
                return data;
            }


            var i = data.IndexOf("[0x", StringComparison.OrdinalIgnoreCase);

            var j = data.IndexOf("]", i + 1, StringComparison.OrdinalIgnoreCase);

            while (i > -1)
            {
                var hex = $"0x{data.Substring(i + 3, j - i - 3).ToUpperInvariant()}";

                var hexInt = Convert.ToInt32(hex, 16);

                data = data[..i]
                       + (char)hexInt + data[(j + 1)..];


                i = data.IndexOf("[0x", i, StringComparison.OrdinalIgnoreCase);
                if (i < 0)
                {
                    break;
                }

                j = data.IndexOf("]", i + 1, StringComparison.OrdinalIgnoreCase);

            }

            return data;
        }

        /// <summary>
        /// String value as SQL string
        /// </summary>
        /// <returns>Value as SQL string formatted</returns>
        public string AsSqlString()
        {
            return string.IsNullOrEmpty(data) ? "null" : $"'{data}'";
        }

        /// <summary>
        /// Make first char of a string a lowercase char
        /// </summary>
        /// <returns>String with first char being lowercase</returns>
        public string FirstCharToLowerCase()
        {
            if (!string.IsNullOrEmpty(data) && char.IsUpper(data[0]))
            {
                return data.Length == 1 ?
                    char.ToLower(data[0]).ToString() :
                    char.ToLower(data[0]) + data[1..];
            }

            return data;
        }

        /// <summary>
        /// Make first char of a string an uppercase char. The rest is lowercase
        /// </summary>
        /// <returns>String with first char being uppercase. The rest is lowercase</returns>
        public string FirstCharToUpperCase()
        {
            return data.Length == 1 ?
                char.ToUpper(data[0]).ToString() :
                char.ToUpper(data[0]) + data[1..].ToLowerInvariant();
        }
    }

    /// <summary>
    ///  Limit the length of a string to a certain value
    /// </summary>
    /// <param name="value">String</param>
    /// <param name="length">Allowed maximum length</param>
    /// <returns>Truncated string</returns>
    public static string? LimitToLength(this string? value, int length)
    {
        if (value is null)
        {
            return null;
        }

        value = value.TrimEnd();

        if (string.IsNullOrEmpty(value) || value.Length <= length)
        {
            return value;
        }

        return value[..length];
    }

    /// <summary>
    /// Get a string froma secure string
    /// </summary>
    /// <param name="value">Secure string</param>
    /// <returns>Clear text string</returns>
    public static string? SecureStringToString(this SecureString? value)
    {
        if (value is null)
        {
            return null;
        }

        var ptr = Marshal.SecureStringToGlobalAllocUnicode(value);
        try
        {
            return Marshal.PtrToStringUni(ptr);
        }
        finally
        {
            Marshal.ZeroFreeGlobalAllocUnicode(ptr);
        }
    }

    /// <param name="value">String to convert</param>
    extension(string value)
    {
        /// <summary>
        /// Convert a string to a <see cref="SecureString"/>
        /// </summary>
        /// <returns><see cref="SecureString"/> instance created</returns>
        public SecureString ToSecureString()
        {
            ArgumentNullException.ThrowIfNull(value);

            var secureValue = new SecureString();

            foreach (var c in value)
            {
                secureValue.AppendChar(c);
            }

            secureValue.MakeReadOnly();
            return secureValue;
        }

        /// <summary>
        /// Repeat a string
        /// </summary>
        /// <param name="n">Number of repetitions</param>
        /// <returns></returns>
        public string Repeat(uint n)
        {
            try
            {
                var textAsSpan = value.AsSpan();
                var span = new Span<char>(new char[textAsSpan.Length * (int)n]);
                for (var i = 0; i < n; i++)
                {
                    textAsSpan.CopyTo(span.Slice(i * textAsSpan.Length, textAsSpan.Length));
                }

                return span.ToString();
            }
            catch (Exception e)
            {
                Debug.Print($"{n} {e.Message}");
                return value;
            }
        }

        /// <summary>
        /// Repeat a string
        /// </summary>
        /// <param name="n">Number of repetitions</param>
        /// <returns></returns>
        public string Repeat(int n)
        {
            try
            {
                var textAsSpan = value.AsSpan();
                var span = new Span<char>(new char[textAsSpan.Length * n]);
                for (var i = 0; i < n; i++)
                {
                    textAsSpan.CopyTo(span.Slice(i * textAsSpan.Length, textAsSpan.Length));
                }

                return span.ToString();
            }
            catch (Exception e)
            {
                Debug.Print($"{n} {e.Message}");
                return value;
            }
        }

        /// <summary>
        /// Count the number of spaces in a string
        /// </summary>
        /// <returns>Number of spaces in a string</returns>
        public int SpaceCount()
        {
            var count = 0;

            if (string.IsNullOrEmpty(value))
            {
                return count;
            }

            var mem = value.AsMemory();
            for (var i = 0; i < mem.Length; i++)
            {
                if (mem.Slice(i, 1).Span[0].Equals(' '))
                {
                    count++;
                }
            }

            return count;
        }

        /// <summary>
        /// Convert a string to a Guid. Invalid input strings end up in a Guid.Empty
        /// </summary>
        /// <returns>Guid or Guid.Empty</returns>
        public Guid ToGuid()
        {
            return Guid.TryParse(value, out var guid) ? guid : Guid.Empty;
        }

        /// <summary>
        /// Escape a string for using it as an XML value
        /// </summary>
        /// <returns>Escaped string</returns>
        public string EscapeForXml()
        {
            return SecurityElement.Escape(value);
        }
    }
}