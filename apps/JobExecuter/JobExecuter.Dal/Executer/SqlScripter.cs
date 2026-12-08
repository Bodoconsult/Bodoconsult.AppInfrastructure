// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;
using System.Diagnostics;
using System.IO;
using JobExecuter.Dal.Extensions;
using Microsoft.SqlServer.Management.Smo;

namespace JobExecuter.Dal.Executer;

/// <summary>
/// Scripts a database, its tables, views, stored procedures, roles and users   
/// </summary>
public class SqlScripter : IDisposable
{
    private readonly Database _database;
    //private readonly string _outputFile;

    private readonly StreamWriter _writer;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="database">Current database</param>
    /// <param name="outputFile">Current output filename</param>
    public SqlScripter(Database database, string outputFile)
    {
        _database = database;
        //_outputFile = outputFile;
        _writer = new StreamWriter(outputFile);
    }

    /// <summary>
    /// Create server logins
    /// </summary>
    /// <param name="server">Current server instance</param>
    public void CreateServerScript(Server server)
    {
        var scriptOptions = new ScriptingOptions
        {
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        foreach (var login in server.Logins)
        {
            if (login.IsSystemObject)
            {
                continue;
            }

            var scripts = login.Script(scriptOptions);

            foreach (var script in scripts)
            {
                _writer.AddSqlContent(script);
            }

            _writer.Flush();
        }
    }

    /// <summary>
    /// Create script for database, roles and users
    /// </summary>
    public void CreateDatabaseScript()
    {
        // Script options
        var scriptOptions = new ScriptingOptions
        {
            IncludeIfNotExists = true,
        };

        //var scripter = new ScriptOptions =
        //    {
        //        AnsiPadding = false,
        //        //AppendToFile = false,
        //        //IncludeIfNotExists = false,
        //        ContinueScriptingOnError = false,
        //        //ConvertUserDefinedDataTypesToBaseType = false,
        //        //WithDependencies = true,
        //        IncludeHeaders = true,
        //        IncludeScriptingParametersHeader = true,
        //        //DriIncludeSystemNames = false,
        //        //SchemaQualify = true,
        //        //Bindings = false,
        //        //NoCollation = true,
        //        //Default = true,
        //        //ScriptForCreateDrop = true,
        //        //ExtendedProperties = true,
        //        // SQL Server 2022
        //        //TargetServerVersion = SqlServerVersion.Version160,
        //        //TargetDatabaseEngineType = DatabaseEngineType.Standalone,
        //        //TargetDatabaseEngineEdition = DatabaseEngineEdition.Express,
        //        //LoginSid = false,
        //        Permissions = false,
        //        //ScriptOwner = false,
        //        //Statistics = false,
        //        //ChangeTracking = false,
        //        //DriAllConstraints = true,
        //        //ScriptDataCompression = true,
        //        //DriForeignKeys = true,
        //        //FullTextIndexes = false,
        //        //DriIndexes = true,
        //        //DriPrimaryKey = true,
        //        //Triggers = false,
        //        //DriUniqueKeys = true,
        //        //FileName = outputFile
        //    }
        //};

        //scriptOptions.WithDependencies = true;
        //scriptOptions.DriAll = true;
        //scriptOptions.Permissions = true;

        // Database general
        _writer.AddSqlComment("Database general");

        var scripts = _database.Script(scriptOptions);
        foreach (var script in scripts)
        {
            _writer.AddSqlContent(script);
        }

        // Roles
        _writer.AddSqlComment("Roles");
        var roles = _database.Roles;

        foreach (var role in roles)
        {
            scripts = role.Script(scriptOptions);
            foreach (var script in scripts)
            {
                _writer.AddSqlContent(script);
            }
        }

        // Users
        _writer.AddSqlComment("Users");
        var users = _database.Users;

        foreach (var user in users)
        {
            scripts = user.Script(scriptOptions);
            foreach (var script in scripts)
            {
                _writer.AddSqlContent(script);
            }
        }

        _writer.Flush();
    }

    /// <summary>
    /// Create script for tables and their dependencies
    /// </summary>
    public void CreateTablesScript()
    {
        foreach (var table in _database.Tables)
        {
            if (table.IsSystemObject)
            {
                continue;
            }

            var scriptOptions = new ScriptingOptions
            {
                WithDependencies = true,
                DriAll = true,
                Permissions = true,
                IncludeIfNotExists = true
            };

            var scripts = table.Script(scriptOptions);

            foreach (var script in scripts)
            {
                _writer.AddSqlContent(script);
            }
        }

        _writer.Flush();
    }

    /// <summary>
    /// Create script for stored procedures
    /// </summary>
    public void CreateStoredProceduresScript()
    {
        var scriptOptions = new ScriptingOptions
        {
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        try
        {
            foreach (var procedure in _database.StoredProcedures)
            {
                Debug.Print($"Scripting stored procedure: {procedure.Name}: {procedure.IsSystemObject}");

                try
                {
                    if (procedure.IsSystemObject)
                    {
                        continue;
                    }

                    var scripts = procedure.Script(scriptOptions);

                    foreach (var script in scripts)
                    {
                        _writer.AddSqlContent(script);
                    }

                    _writer.Flush();
                }
                catch (Exception e)
                {
                    Debug.Print(e.Message);
                }
            }
        }
        catch (Exception e)
        {
            Debug.Print(e.Message);
        }

        _writer.Flush();
    }

    /// <summary>
    /// Create script for user-defined functions
    /// </summary>
    public void CreateUserdefinedFunctionsScript()
    {
        var scriptOptions = new ScriptingOptions
        {
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        try
        {
            foreach (var function in _database.UserDefinedFunctions)
            {
                Debug.Print($"Scripting user-defined function: {function.Name}: {function.IsSystemObject}");

                try
                {
                    if (function.IsSystemObject)
                    {
                        continue;
                    }

                    var scripts = function.Script(scriptOptions);

                    foreach (var script in scripts)
                    {
                        _writer.AddSqlContent(script);
                    }

                    _writer.Flush();
                }
                catch (Exception e)
                {
                    Debug.Print(e.Message);
                }
            }
        }
        catch (Exception e)
        {
            Debug.Print(e.Message);
        }

        _writer.Flush();
    }

    /// <summary>
    /// Create scripts for views
    /// </summary>
    public void CreateViewsScript()
    {
        var scriptOptions = new ScriptingOptions
        {
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        foreach (var view in _database.Views)
        {
            if (view.IsSystemObject)
            {
                continue;
            }

            var scripts = view.Script(scriptOptions);

            foreach (var script in scripts)
            {
                _writer.AddSqlContent(script);
            }
        }

        _writer.Flush();
    }
    
    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    public void Dispose()
    {
        _writer.Flush();
        _writer?.Dispose();
    }
}