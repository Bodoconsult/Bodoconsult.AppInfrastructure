// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Diagnostics;
using System.IO;

namespace JobExecuter.Dal.Extensions;

/// <summary>
/// Extensions for <see cref="StreamWriter"/>
/// </summary>
public static class StreamWriterExtensions
{
    /// <param name="writer">Current writer</param>
    extension(StreamWriter writer)
    {
        /// <summary>
        /// Add a SQL comment
        /// </summary>
        /// <param name="comment">Comment to write</param>
        public void AddSqlComment(string comment)
        {
            writer.WriteLine(string.Empty);
            writer.WriteLine("--");
            writer.WriteLine($"-- {comment}");
            writer.WriteLine("--");
        }

        /// <summary>
        /// Add a SQL content
        /// </summary>
        /// <param name="content">Content to write</param>
        public void AddSqlContent(string content)
        {
            Debug.Print(content);
            writer.WriteLine(content);
            writer.WriteLine(string.Empty);
            writer.WriteLine("GO");
            writer.WriteLine(string.Empty);
        }

        /// <summary>
        /// Add a GO section to the script
        /// </summary>
        public void AddSqlGo()
        {
            writer.WriteLine(string.Empty);
            writer.WriteLine("GO");
            writer.WriteLine(string.Empty);
        }
    }
}