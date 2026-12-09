// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Factories;
using System.Collections.Generic;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Task to take a full script of the requested databases on a Microsoft® SqlServer
/// </summary>
/// <remarks>Uses SMO to script the requested databases</remarks>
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