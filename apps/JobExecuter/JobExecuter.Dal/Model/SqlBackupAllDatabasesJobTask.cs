// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;
using DocumentFormat.OpenXml.Drawing;
using DocumentFormat.OpenXml.Spreadsheet;
using DocumentFormat.OpenXml.Wordprocessing;
using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Factories;
using Microsoft.SqlServer.Management.Smo;
using MimeKit;
using static Azure.Core.HttpHeader;
using static System.Net.WebRequestMethods;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Task to take a full backup for all SQL databases (with exception of TempDb) on a Microsoft® SqlServer starting with version 2008.
/// </summary>
/// <remarks>Uses the following SQl statement: BACKUP DATABASE [{0}] TO DISK = N'{1}' WITH  INIT, SKIP, FORMAT,  NOUNLOAD,  NAME = N'{0} full backup'
///
/// If you can't access an SMB drive with an IP address in the UNC path, try to use NetBIOS or FQDN instead.
/// See https://learn.microsoft.com/en-us/answers/questions/5830388/how-to-get-a-task-scheduler-task-to-access-an-smb
///
/// Starting with Windows Server 2019 certain remote services are closed by default. This may lead to authentification issues with remote SqLServers from a JobExecuter instances started by Windows TaskScheduler. 
/// To resolve it, run Enable-WSManCredSSP Client –DelegateComputer ??schedTaskHost?? on the task server and Enable-WSManCredSSP Server on the SQL servers.
///
/// If you try to access a remote SqlServer from JobExecuter started by TaskScheduler you may receive a error message "Login Failed for user: 'NT AUTHORITY\ANONYMOUS LOGON'". In this case there may be issues with the Service Principal Names (SPNs) connecting the SqlServer service account with the SqlServ instance in Active Directory. The SPN is used to evaluate the user permission of the user starting the TaskScheduler job in the database. For general info on this topic see [consistent-authentication-connectivity-issues] (https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/connect/consistent-authentication-connectivity-issues#types-of-errors). A more practical guide is [sql-server-spns-and-kerberos-a-practical-end-to-end-guide](https://sqlyard.com/2025/09/29/sql-server-spns-and-kerberos-a-practical-end-to-end-guide/).
/// </remarks>
/// <example>
/// <include file='..\Samples\SqlBackupAllDatabasesJobTask.xml' path='*'/>
///  </example>
public sealed class SqlBackupAllDatabasesJobTask : SqlBaseJobTask
{
    /// <summary>
    /// Local target folder to backup database in
    /// </summary>
    /// <remarks>SqlServer runs backup under the service account of SqlServer service. This account doesn't have network access. 
    /// Therefore a direct backup to a network location is not possible normally. 
    /// Backup to local target and then moving the backup file to a network location is possible.</remarks>
    public string LocalTarget { get; set; }

    /// <summary>
    /// Target folder for the backup on a network share (if requested).
    /// </summary>
    /// <remarks>SqlServer runs backup under the service account of SqlServer service. This account doesn't have network access. 
    /// Therefore a direct backup to a network location is not possible normally. 
    /// Backup to local target and then moving the backup file to a network location is possible.</remarks>
    public string NetworkTarget { get; set; }

    /// <summary>
    /// File name schema for the backup file. ;ust contain placeholders. 
    /// Otherwise all backups are made to the same file (and overwrite it with each backup)
    /// Must contain placeholders:
    /// ??server?? = Server name or Server and instance name
    /// ??database?? = database name
    /// Optional placeholders are:
    /// ??date?? = date in format yyyymmdd
    /// ??time?? = date and time in format yyyymmddhhnn
    /// </summary>
    public string FileName { get; set; }

    /// <summary>
    /// Remove local backup files after copying to network. Default: false
    /// </summary>
    public bool RemoveLocalBackup { get; set; }

    /// <inheritdoc />
    public override ITaskExecuterFactory GetFactory()
    {
        return new SqlBackupAllDatabasesExecuterFactory();
    }
}