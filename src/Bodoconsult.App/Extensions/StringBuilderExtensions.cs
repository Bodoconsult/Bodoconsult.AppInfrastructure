// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Text;

namespace Bodoconsult.App.Extensions;

/// <summary>
/// Extensions for <see cref="StringBuilder"/> instances
/// </summary>
public static class StringBuilderExtensions
{
    /// <summary>
    /// Save content of the StringBuilder to a file
    /// </summary>
    /// <param name="o"></param>
    /// <param name="fileName">Full path of a file</param>
    /// <param name="append"></param>
    /// <returns></returns>
    public static StringBuilder SaveAsFile(this StringBuilder o, string fileName, bool append)
    {
        try
        {
            var sw = new StreamWriter(fileName, append, Encoding.GetEncoding("utf-8"));
            sw.Write(o.ToString());
            sw.Close();
        }
        catch (Exception ex)
        {
            throw new FieldAccessException($"File {fileName} is blocked:\r\n{ex.Message}");
        }

        return o;
    }
}