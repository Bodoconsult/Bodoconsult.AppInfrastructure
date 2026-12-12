// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using JobExecuter.Base;
using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Factories;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Task to clean a folder from old files
/// </summary>
/// <example>
/// <include file='..\Samples\FolderCleanJobTask.xml' path='*'/>
///  </example>
/// <remarks>If you can't access an SMB drive with an IP address in the UNC path, try to use NetBIOS or FQDN instead.
/// See https://learn.microsoft.com/en-us/answers/questions/5830388/how-to-get-a-task-scheduler-task-to-access-an-smb
/// </remarks>
public sealed class FolderCleanJobTask : BaseJobTask
{
    /// <summary>
    /// Path to clean
    /// </summary>
    public string FolderPath { get; set; }

    /// <summary>
    /// Clean folder from files older then X days
    /// </summary>
    public int Days { get; set; }

    /// <inheritdoc />
    public override ITaskExecuterFactory GetFactory()
    {
        return new FolderCleanExecuterFactory();
    }
}