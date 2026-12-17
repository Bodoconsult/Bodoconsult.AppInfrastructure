// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Factories;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Task to run a SQL batch from a file or from a string against a Microsoft® SqlServer 
/// </summary>
/// <remarks>SQL statements must be separated by GO. The SQL statements must address database correctly, i.e EXEC testdb.dbo.TestProc.
/// All SQL statements are running on the same connection. This makes it possible to use temporary tables in SQL statements.
///
///
/// Starting with Windows Server 2019 certain remote services are closed by default. This may lead to authentification issues with remote SqLServers from a JobExecuter instances started by Windows TaskScheduler. 
/// To resolve it, run Enable-WSManCredSSP Client –DelegateComputer ??schedTaskHost?? on the task server and Enable-WSManCredSSP Server on the SQL servers.
///
/// If you try to access a remote SqlServer from JobExecuter started by TaskScheduler you may receive a error message "Login Failed for user: 'NT AUTHORITY\ANONYMOUS LOGON'". In this case there may be issues with the Service Principal Names (SPNs) connecting the SqlServer service account with the SqlServ instance in Active Directory. The SPN is used to evaluate the user permission of the user starting the TaskScheduler job in the database. For general info on this topic see [consistent-authentication-connectivity-issues] (https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/connect/consistent-authentication-connectivity-issues#types-of-errors). A more practical guide is [sql-server-spns-and-kerberos-a-practical-end-to-end-guide](https://sqlyard.com/2025/09/29/sql-server-spns-and-kerberos-a-practical-end-to-end-guide/).
/// </remarks>
/// <example>
/// <include file='..\Samples\SqlBatchJobTask.xml' path='*'/>
///  </example>
public sealed class SqlBatchJobTask : SqlBaseJobTask
{
    /// <summary>
    /// Name of the database to run the batch file in
    /// </summary>
    public string DatabaseName { get; set; }

    /// <summary>
    /// Path to the SQL batch file to run
    /// </summary>
    public string FileName { get; set; }

    /// <summary>
    /// Direct batch SQL to run
    /// </summary>
    public string BatchContent { get; set; }

    /// <summary>
    /// Get the factory for the task's executer class
    /// </summary>
    /// <returns>Task executer factory</returns>
    public override ITaskExecuterFactory GetFactory()
    {
        return new SqlBatchExecuterFactory();
    }
}