// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using DocumentFormat.OpenXml.Wordprocessing;
using JobExecuter.Base;
using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Model;
using Microsoft.Data.SqlClient;
using Microsoft.SqlServer.Management.Common;
using Microsoft.SqlServer.Management.Smo;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text;

namespace JobExecuter.Dal.Executer;

/// <summary>
/// Run a SQL batch from a file or from a string
/// </summary>
internal class SqlDatabaseScriptingExecuter : BaseExecuter
{
    //private const string ConnectionString = "Data Source={0};Initial Catalog={1};Integrated Security=SSPI;TrustServerCertificate=True";

    private readonly SqlDatabaseScriptingJobTask _jobTask;

    /// <summary>
    /// Run job task
    /// </summary>
    /// <returns>true in case of success</returns>
    public override bool Run()
    {
        var result = true;

        //try
        //{
        var server = new Server(_jobTask.Server)
        {
            ConnectionContext =
                {
                    LoginSecure = true,
                    
                }
        };

        server.ConnectionContext.Connect();

        foreach (var database in _jobTask.Databases)
        {
            SetStatus("Start scripting run for database {1} on server '{0}'...", _jobTask.Server, database.Name);

            var scripter = new SqlScripter(server.Databases[database.Name], database.Name, _jobTask.TargetFolder);
            scripter.SetStatusDelegate = SetStatus;
            //scripter.CreateServerScript(server);
            scripter.CreateDatabaseScript();
            scripter.CreateTablesScript();
            scripter.CreateViewsScript();
            scripter.CreateStoredProceduresScript();
            scripter.CreateUserDefinedFunctionsScript();
            scripter.CreateScriptForTableContent(database.TablesToScript);
            scripter.Dispose();

            SetStatus("Scripting run for database {1} on server '{0}' done with {2} error(s)!", _jobTask.Server,
                database.Name, Errors.Count);
        }

        server.ConnectionContext.Disconnect();
        //}
        //catch (Exception ex)
        //{
        //    result = false;
        //    var msg = $"SqlBatchExecuter:run:'{_jobTask.Server}\\{_jobTask.DatabaseName}'!";
        //    Errors.Add(new Exception(msg, ex));
        //    SetStatus(msg);
        //}

        return result;
    }

    /// <summary>
    /// ctor to initialize task with job data
    /// </summary>
    /// <param name="jobTask">job task to run</param>
    public SqlDatabaseScriptingExecuter(IJobTask jobTask)
        : base(jobTask)
    {
        _jobTask = (SqlDatabaseScriptingJobTask)jobTask;
    }
}