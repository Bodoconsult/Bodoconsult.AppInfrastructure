// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Factories;
using System.Collections.Generic;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Task to take a full script of the requested databases on a Microsoft® SqlServer
/// </summary>
/// <remarks>Uses SMO to script the requested databases.
///
///
/// Starting with Windows Server 2019 certain remote services are closed by default. This may lead to authentification issues with remote SqLServers from a JobExecuter instances started by Windows TaskScheduler. 
/// To resolve it, run Enable-WSManCredSSP Client –DelegateComputer ??schedTaskHost?? on the task server and Enable-WSManCredSSP Server on the SQL servers.
///
/// If you try to access a remote SqlServer from JobExecuter started by TaskScheduler you may receive a error message "Login Failed for user: 'NT AUTHORITY\ANONYMOUS LOGON'". In this case there may be issues with the Service Principal Names (SPNs) connecting the SqlServer service account with the SqlServ instance in Active Directory. The SPN is used to evaluate the user permission of the user starting the TaskScheduler job in the database. For general info on this topic see [consistent-authentication-connectivity-issues] (https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/connect/consistent-authentication-connectivity-issues#types-of-errors). A more practical guide is [sql-server-spns-and-kerberos-a-practical-end-to-end-guide](https://sqlyard.com/2025/09/29/sql-server-spns-and-kerberos-a-practical-end-to-end-guide/).
/// </remarks>
/// <example>
/// <include file='..\Samples\SqlDatabaseScriptingJobTask.xml' path='*'/>
///  </example>
public sealed class SqlDatabaseScriptingJobTask : SqlBaseJobTask
{
    /// <summary>
    /// List with all databases to script
    /// </summary>
    public List<DatabaseInfo> Databases { get; set; } = [];

    /// <summary>
    /// Target folder to store the SQL script of the databases in
    /// </summary>
    public string TargetFolder { get; set; }

    /// <summary>
    /// Get the factory for the task's executer class
    /// </summary>
    /// <returns>Task executer factory</returns>
    public override ITaskExecuterFactory GetFactory()
    {
        return new SqlDatabaseScriptingExecuterFactory();
    }
}