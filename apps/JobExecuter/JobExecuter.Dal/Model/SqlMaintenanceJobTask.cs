// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Model;
using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Factories;
using JobExecuter.Dal.Interfaces;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Job to perfrom maintenance on a Microsoft® SqlServer instance
/// </summary>
/// <remarks>Needs sysadmin permissions to run successfully on the instance of SqlServer.
///
/// Starting with Windows Server 2019 certain remote services are closed by default. This may lead to authentification issues with remote SqLServers from a JobExecuter instances started by Windows TaskScheduler. 
/// To resolve it, run Enable-WSManCredSSP Client –DelegateComputer ??schedTaskHost?? on the task server and Enable-WSManCredSSP Server on the SQL servers.
///
/// If you try to access a remote SqlServer from JobExecuter started by TaskScheduler you may receive a error message "Login Failed for user: 'NT AUTHORITY\ANONYMOUS LOGON'". In this case there may be issues with the Service Principal Names (SPNs) connecting the SqlServer service account with the SqlServ instance in Active Directory. The SPN is used to evaluate the user permission of the user starting the TaskScheduler job in the database. For general info on this topic see [consistent-authentication-connectivity-issues] (https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/connect/consistent-authentication-connectivity-issues#types-of-errors). A more practical guide is [sql-server-spns-and-kerberos-a-practical-end-to-end-guide](https://sqlyard.com/2025/09/29/sql-server-spns-and-kerberos-a-practical-end-to-end-guide/).
/// </remarks>
/// <example>
/// <include file='..\Samples\SqlMaintenanceJobTask.xml' path='*'/>
///  </example>
public sealed class SqlMaintenanceJobTask : SqlBaseJobTask, IDocuBaseJobTask
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public SqlMaintenanceJobTask()
    {
        FragmentationLevel1 = 5;
        FragmentationLevel2 = 30;
    }

    /// <summary>
    /// Mail receiver(s) separated by semicolon. Intended to use for mail compliance report to compliance process owner
    /// </summary>
    public string MailTo { get; set; }

    /// <summary>
    /// Title for documentation
    /// </summary>
    public string Title { get; set; }

    /// <summary>
    /// Export documentation to HTML
    /// </summary>
    public string HtmlTargetFileName { get; set; }


    /// <summary>
    /// Export documentation to PDF
    /// </summary>
    public string PdfTargetFileName { get; set; }


    /// <summary>
    /// Export documentation as <see cref="StructuredText"/> object to JSON.
    /// If empty, the file will be placed in app subfolder docu with the name "job_docu.json" 
    /// </summary>
    public string JsonTargetFileName { get; set; }


    /// <summary>
    /// Fragmentation level 1 (low ->medium) in percent. 50 means 50 percent. Default: 5
    /// </summary>
    public int FragmentationLevel1 { get; set; }


    /// <summary>
    /// Fragmentation level 2 (medium -> high) in percent. 50 means 50 percent. Default: 30
    /// </summary>
    public int FragmentationLevel2 { get; set; }

    /// <summary>
    /// Get the factory for the task's executer class
    /// </summary>
    /// <returns>Task executer factory</returns>
    public override ITaskExecuterFactory GetFactory()
    {
        return new SqlMaintenanceExecuterFactory();
    }
}