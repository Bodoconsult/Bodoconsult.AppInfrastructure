// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;

namespace JobExecuter.Dal.Helpers;

/// <summary>
/// Helper class for naming issues
/// </summary>
public static class NamingHelper
{
    /// <summary>
    /// Get the computer name
    /// </summary>
    /// <returns></returns>
    public static string GetComputerName()
    {
        return Environment.MachineName;
    }

    /// <summary>
    /// Clear a path from possible placeholders
    /// </summary>
    /// <param name="path">path to clear from placeholders</param>
    /// <param name="server">server namme or server and instance name</param>
    /// <param name="database">databse name</param>
    /// <returns></returns>
    public static string ClearPath(string path, string server, string database)
    {
        server = server.Replace("\\", "_", StringComparison.OrdinalIgnoreCase)
            .Replace("(", string.Empty, StringComparison.OrdinalIgnoreCase)
            .Replace(")", string.Empty, StringComparison.OrdinalIgnoreCase)
            .Replace(".", Environment.MachineName, StringComparison.OrdinalIgnoreCase)
            .Replace("(local)", Environment.MachineName, StringComparison.OrdinalIgnoreCase);

        return path.Replace("??server??", server).Replace("??database??", database, StringComparison.OrdinalIgnoreCase)
            .Replace("??date??", $"{DateTime.Now:yyyyMMdd}", StringComparison.OrdinalIgnoreCase)
            .Replace("??time??", $"{DateTime.Now:yyyyMMddHHmm}", StringComparison.OrdinalIgnoreCase);
    }

}