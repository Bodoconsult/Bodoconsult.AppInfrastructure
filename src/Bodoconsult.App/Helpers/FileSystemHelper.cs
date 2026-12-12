// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Diagnostics;
using System.Globalization;
using System.Text;

namespace Bodoconsult.App.Helpers;

/// <summary>
/// Helper class for file system relevante methods
/// </summary>
public static class FileSystemHelper
{
    private static string _appPath = string.Empty;

    /// <summary>
    /// Checks if a string contains invalid chars and returns the first invalid char
    /// </summary>
    /// <param name="valueToCheck">Value to check</param>
    /// <returns>Invalid char or null</returns>
    public static string CheckForInvalidChars(string valueToCheck)
    {
        var s = new StringBuilder();

        foreach (var invalidFileNameChar in Path.GetInvalidFileNameChars())
        {
            if (valueToCheck.Contains(invalidFileNameChar.ToString(CultureInfo.InvariantCulture)))
            {
                s.Append($"{invalidFileNameChar} (\\u{(int)invalidFileNameChar:0000}), ");
            }
        }

        var result = s.ToString();

        return result.EndsWith(", ", StringComparison.OrdinalIgnoreCase) ? result[..^2] : result;
    }

    /// <summary>
    /// Get the plain name of a file without extension and folder path
    /// </summary>
    /// <param name="fullPath">Full path to the file</param>
    /// <returns>Plain file name</returns>
    public static string GetFileNameWithoutExtension(string? fullPath)
    {
        return string.IsNullOrEmpty(fullPath) ? string.Empty : Path.GetFileNameWithoutExtension(fullPath);
    }

    /// <summary>
    /// Run a file in debug  mode only
    /// </summary>
    /// <param name="fileName">Full file path</param>
    public static void RunInDebugMode(string fileName)
    {
        if (!Debugger.IsAttached)
        {
            return;
        }

        var startInfo = new ProcessStartInfo
        {
            FileName = fileName,
            UseShellExecute = true
        };
        Process.Start(startInfo)?.WaitForExit(5000);
    }

    /// <summary>
    /// Run a file
    /// </summary>
    /// <param name="fileName">Full file path</param>
    public static void Run(string fileName)
    {
        var startInfo = new ProcessStartInfo
        {
            FileName = fileName,
            UseShellExecute = true
        };
        Process.Start(startInfo);
    }

    /// <summary>
    /// Get path of current application
    /// </summary>
    /// <returns>current application path</returns>
    public static string GetAppPath()
    {
        if (!string.IsNullOrEmpty(_appPath))
        {
            return _appPath;
        }

        var s = Environment.ProcessPath;

        ArgumentNullException.ThrowIfNull(s);

        s = new FileInfo(s).DirectoryName;

        _appPath = s ?? string.Empty;
        return _appPath;
    }

    /// <summary>
    /// Check if a file is existing and if yes delete it
    /// </summary>
    /// <param name="fileName">File to be deleted</param>
    public static void DeleteFile(string fileName)
    {
        if (File.Exists(fileName))
        {
            File.Delete(fileName);
        }
    }

    /// <summary>
    /// Check if a directory is existing and if yes delete it (with all content recursively)
    /// </summary>
    /// <param name="directoryName">Directory to be deleted</param>
    public static void DeleteDirectory(string directoryName)
    {
        if (Directory.Exists(directoryName))
        {
            Directory.Delete(directoryName, true);
        }
    }

    /// <summary>
    /// Create a directory if it is not existing already
    /// </summary>
    /// <param name="directoryName">Directory to be created</param>
    /// <returns>True if the directory was created else false</returns>
    public static bool CreateDirectory(string directoryName)
    {
        if (Directory.Exists(directoryName))
        {
            return false;
        }

        // Check UNC path for beeing long enough to create the directory
        if (directoryName.StartsWith(@"\\", StringComparison.OrdinalIgnoreCase))
        {
            var s = directoryName.Replace(@"\\", string.Empty, StringComparison.OrdinalIgnoreCase).Split('\\', StringSplitOptions.RemoveEmptyEntries);
            if (s.Length < 3)
            {
                return false;
            }
        }

        Directory.CreateDirectory( directoryName);
        return true;
    }
}