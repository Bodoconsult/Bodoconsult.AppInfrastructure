// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using DocumentFormat.OpenXml.Math;
using System.Diagnostics;
using System.IO;

namespace JobExecuter.Dal.Extensions
{
    public static class StreamWriterExtensions
    {
        public static void AddSqlComment(this StreamWriter writer, string comment)
        {
            writer.WriteLine("--");
            writer.WriteLine($"-- {comment}");
            writer.WriteLine("--");
        }

        public static void AddSqlContent(this StreamWriter writer, string content)
        {
            Debug.Print(content);
            writer.WriteLine(content);
            writer.WriteLine("GO");
        }
    }
}
