// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Helpers;
using Bodoconsult.Database.Interfaces;
using Bodoconsult.Database.SqlClient;
using JobExecuter.Base.Interfaces;
using JobExecuter.Dal.Delegates;
using JobExecuter.Dal.Extensions;
using Microsoft.SqlServer.Management.Smo;
using System;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Text;

namespace JobExecuter.Dal.Executer;

/// <summary>
/// Scripts a database, its tables, views, stored procedures, roles and users   
/// </summary>
public partial class SqlScripter : IDisposable
{
    private const string BinaryTemplate = "UPDATE {0}\r\nSET {1}=(SELECT * FROM OPENROWSET(BULK N'??Path??{2}', SINGLE_BLOB) as imageData)\r\n??Where??";
    private readonly Database _database;
    private readonly string _outputFolder;

    private readonly StreamWriter _writer;

    private readonly SqlClientConnManager _db;
    private int _binaryCounter;
    private readonly string _databaseName;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="database">Current database</param>
    /// <param name="databaseName">Current database name</param>
    /// <param name="outputFolder">Output folder for the script files</param>
    public SqlScripter(Database database, string databaseName, string outputFolder)
    {
        _database = database;
        _outputFolder = outputFolder;
        _databaseName = databaseName;

        var outputFile = Path.Combine(outputFolder, $"{database.Name}.sql");

        _writer = new StreamWriter(outputFile);

        _db = new SqlClientConnManager(
            $"{database.Parent.ConnectionContext.ConnectionString};Initial Catalog={databaseName}");
    }

    /// <summary>
    /// Send status changed message delegate
    /// </summary>
    public SetStatusDelegate SetStatusDelegate { get; set; } = (_, _) => { };

    /// <summary>
    /// Use SELECT-Statement instead of INSERT ... VALUES to insert single data rows in a table. Defaults to false
    /// </summary>
    public bool UseSelectForInserts;

    /// <summary>
    /// Create server logins
    /// </summary>
    /// <param name="server">Current server instance</param>
    public void CreateServerScript(Server server)
    {
        SetStatusDelegate.Invoke("Creating server script for database {0}...", _databaseName);

        var scriptOptions = new ScriptingOptions
        {
            AnsiPadding = false,
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        foreach (var login in server.Logins)
        {
            if (login.IsSystemObject || login.IsDisabled || login.IsSystemObject || login.LoginType is not (LoginType.WindowsUser or LoginType.SqlLogin or LoginType.WindowsGroup)
                || login.Name.StartsWith("NT SERVICE", StringComparison.OrdinalIgnoreCase) || login.Name.StartsWith("NT-AUT", StringComparison.OrdinalIgnoreCase)
                || login.Name.StartsWith("VORDEFINIERT", StringComparison.OrdinalIgnoreCase) || login.Name.StartsWith("PREDEFINED", StringComparison.OrdinalIgnoreCase))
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
        SetStatusDelegate.Invoke("Creating database script for database {0}...", _databaseName);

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

        // Use database
        _writer.AddSqlComment("Use database");
        _writer.AddSqlContent($"USE [{_databaseName}];");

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

        //// Users
        //_writer.AddSqlComment("Users");
        //var users = _database.Users;

        //foreach (var user in users)
        //{
        //    scripts = user.Script(scriptOptions);
        //    foreach (var script in scripts)
        //    {
        //        _writer.AddSqlContent(script);
        //    }
        //}

        _writer.Flush();
    }

    /// <summary>
    /// Create script for tables and their dependencies
    /// </summary>
    public void CreateTablesScript()
    {
        SetStatusDelegate.Invoke("Creating table scripts for database {0}...", _databaseName);

        var scriptOptions = new ScriptingOptions
        {
            AnsiPadding = false,
            WithDependencies = true,
            DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true
        };

        foreach (var table in _database.Tables)
        {
            if (table.IsSystemObject)
            {
                continue;
            }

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
        SetStatusDelegate.Invoke($"Scripting stored procedures for database {_databaseName}");

        var scriptOptions = new ScriptingOptions
        {
            AnsiPadding = false,
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        try
        {
            foreach (var procedure in _database.StoredProcedures)
            {
                try
                {
                    if (procedure.IsSystemObject)
                    {
                        continue;
                    }

                    SetStatusDelegate.Invoke($"Scripting stored procedure: {procedure.Name}: {procedure.IsSystemObject}");

                    var scripts = procedure.Script(scriptOptions);

                    foreach (var script in scripts)
                    {
                        if (string.IsNullOrEmpty(script))
                        {
                            continue;
                        }

                        _writer.AddSqlContent(script);
                    }

                    _writer.Flush();
                }
                catch (Exception e)
                {
                    Debug.Print(e.Message);
                    Console.WriteLine(e.Message);
                }
            }
        }
        catch (Exception e)
        {
            Debug.Print(e.Message);
            Console.WriteLine(e.Message);
        }

        _writer.Flush();
    }

    /// <summary>
    /// Create script for user-defined functions
    /// </summary>
    public void CreateUserDefinedFunctionsScript()
    {
        SetStatusDelegate.Invoke("Creating user-defined function scripts for database {0}...", _databaseName);

        var scriptOptions = new ScriptingOptions
        {
            AnsiPadding = false,
            //WithDependencies = true,
            //DriAll = true,
            Permissions = true,
            IncludeIfNotExists = true,
        };

        try
        {
            foreach (var function in _database.UserDefinedFunctions)
            {
                try
                {
                    if (function.IsSystemObject)
                    {
                        continue;
                    }

                    Debug.Print($"Scripting user-defined function: {function.Name}: {function.IsSystemObject}");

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
        SetStatusDelegate.Invoke("Creating view scripts for database {0}...", _databaseName);

        var scriptOptions = new ScriptingOptions
        {
            AnsiPadding = false,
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

    /// <summary>
    /// Create script for table contents
    /// </summary>
    /// <param name="tablesToScript">List with table names to script the content for</param>
    public void CreateScriptForTableContent(List<string> tablesToScript)
    {
        foreach (var tableName in tablesToScript)
        {
            CreateScriptForTableContent(tableName);
        }
    }

    /// <summary>
    /// Create script for table content
    /// </summary>
    /// <param name="tableToScript">Table name to script the content for</param>
    public void CreateScriptForTableContent(string tableToScript)
    {
        SetStatusDelegate.Invoke("Creating table content script for table {0}.{1}...", _databaseName, tableToScript);

        var ci = CultureInfo.InvariantCulture;

        var schemaName = "dbo";
        var tableName = tableToScript;

        if (tableToScript.Contains('.'))
        {
            var parts = tableToScript.Split('.');
            schemaName = parts[0];
            tableName = parts[1];
        }

        var sql = $@"SELECT C.COLUMN_Name as ColName
	                            , c.Is_Nullable
	                            , case when isnull(IsPK,0)=0 then 0 else 1 end	as PK
	                            , column_default
	                            , Data_type
	                            , Character_maximum_length	                            
                                , cast(isnull(seed_value,0) as bit) as identity_column
	                            , seed_value
	                            , increment_value
                            FROM INFORMATION_SCHEMA.COLUMNS c
									left join sys.identity_columns i
										on object_id(C.TABLE_NAME)=i.object_id
											and C.COLUMN_NAME=i.name
											
									 left join (select x.TABLE_SCHEMA,x.TABLE_NAME, COLUMN_NAME, 1 as IsPK
									FROM INFORMATION_SCHEMA.CONSTRAINT_COLUMN_USAGE y
										inner join INFORMATION_SCHEMA.TABLE_CONSTRAINTS x
										on y.TABLE_SCHEMA=x.TABLE_SCHEMA
											and y.TABLE_NAME=x.TABLE_NAME
									WHERE CONSTRAINT_TYPE='PRIMARY KEY'
									GROUP BY x.TABLE_SCHEMA,x.TABLE_NAME, COLUMN_NAME
									) as CON
		                            on 	 c.TABLE_SCHEMA	= Con.TABLE_SCHEMA
			                             AND c.TABLE_NAME = Con.TABLE_NAME
										and c.COLUMN_NAME=Con.COLUMN_NAME
                            WHERE C.TABLE_SCHEMA= '{schemaName}' AND C.TABLE_NAME = '{tableName}'";

        var insert = $"INSERT INTO [{schemaName}].[{tableName}](";
        var select = string.Empty;
        var where = $"where not exists (select * from [{schemaName}].[{tableName}] where ";
        var where1 = "where ";
        var identityInsert = false;

        var dt = _db.GetDataTable(sql);

        foreach (DataRow r in dt.Rows)
        {
            identityInsert = Convert.ToBoolean(r["identity_column"]);

            switch (r["data_type"].ToString()?.ToLowerInvariant())
            {
                case "varbinary":
                    // Handled separately below
                    break;
                case "varchar":
                case "char":
                case "nchar":
                case "nvarchar":
                case "text":
                case "ntext":
                case "uniqueidentifier":
                    insert += $"[{r["ColName"]}],";
                    select += $"'??{r["ColName"]}??', ";
                    if (r["pk"].ToString() == "1")
                    {
                        where += $"[{r["ColName"]}]='??{r["ColName"]}??' AND ";
                        where1 += $"[{r["ColName"]}]='??{r["ColName"]}??' AND ";
                    }
                    break;
                case "timestamp":
                    break;
                default:
                    insert += $"[{r["ColName"]}],";
                    select += $"??{r["ColName"]}??, ";
                    if (r["pk"].ToString() == "1")
                    {
                        where += $"[{r["ColName"]}]='??{r["ColName"]}??' AND ";
                        where1 += $"[{r["ColName"]}]='??{r["ColName"]}??' AND ";
                    }
                    break;
            }
        }

        insert = $"{insert[..^1]})\r\n";
        select = select[..^2];
        where = $"{where[..^5]})\r\n";
        where1 = $"{where1[..^5]}\r\n";

        var template = insert + (UseSelectForInserts ? $"SELECT {@select}\r\n{@where}" : $"VALUES ({@select})\r\n");

        var sql1 = $"select * from [{schemaName}].[{tableName}]";

        if (identityInsert)
        {
            _writer.AddSqlContent($"SET Identity_Insert [{schemaName}].[{tableName}] ON");
            _writer.AddSqlGo();
        }

        var data = _db.GetDataReader(sql1);

        var rowCounter = 1;
        var nCount = data.FieldCount;

        var sql0 = string.Format("select count(*) from [{1}].[{0}]", tableName, schemaName);
        var rowCount = Convert.ToInt32(_db.ExecWithResult(sql0));


        var message = $"    Table {tableName}: {{0}}/{rowCount}";

        var fields = new List<string>(nCount);
        for (var i = 0; i < nCount; i++)
        {
            fields.Add($"??{data.GetName(i)}??");
        }

        while (data.Read())
        {
            var s = new StringBuilder(template, 10000);
            var w = new StringBuilder(where1, 10000);

            var bin = new StringBuilder(10000);

            if (rowCounter % 1000 == 0)
            {
                SetStatusDelegate.Invoke(string.Format(message, rowCounter));
                _writer.Flush();
            }

            var values = new object[nCount];

            // ReSharper disable ReturnValueOfPureMethodIsNotUsed
            data.GetValues(values);
            // ReSharper restore ReturnValueOfPureMethodIsNotUsed

            for (var i = 0; i < nCount; i++)
            {
                switch (values[i].GetType().Name.ToLowerInvariant())
                {
                    case "byte[]":
                        _binaryCounter++;

                        var importfile = $"{_databaseName}BinaryData{_binaryCounter}.bin";
                        var filename = Path.Combine(_outputFolder, importfile);

                        FileSystemHelper.DeleteFile(filename);

                        var array = (byte[])values[i];
                        if (array.Length > 0)
                        {
                            var fs = File.OpenWrite(filename);
                            fs.Write(array, 0, array.Length);
                            fs.Close();


                            var m = string.Format(BinaryTemplate, tableName, $"[{fields[i].Replace("??", "")}]", importfile);

                            bin.Append(m);
                        }

                        break;
                    case "boolean":
                    case "bool":
                        s.Replace(fields[i], !Convert.ToBoolean(values[i]) ? "0" : "1");
                        w.Replace(fields[i], !Convert.ToBoolean(values[i]) ? "0" : "1");
                        break;
                    case "single":
                    case "double":
                    case "decimal":
                        s.Replace(fields[i], values[i].ToString()?.Replace(",", "."));
                        w.Replace(fields[i], values[i].ToString()?.Replace(",", "."));
                        break;
                    case "datetime":
                    case "smalldatetime":
                        var d = Convert.ToDateTime(values[i], ci);
                        s.Replace(fields[i], $"CONVERT(datetime, '{d.ToString("yyyy-MM-dd HH:mm:ss", ci)}', 120)");
                        w.Replace(fields[i], $"CONVERT(datetime, '{d.ToString("yyyy-MM-dd HH:mm:ss", ci)}', 120)");
                        break;
                    case "dbnull":
                        s.Replace(fields[i], "NULL");
                        break;
                    case "timestamp":
                        break;
                    default:
                        s.Replace(fields[i], values[i].ToString()?.Replace("'", "''"));
                        w.Replace(fields[i], values[i].ToString()?.Replace("'", "''"));
                        break;
                }
            }

            bin.Replace("??Where??", w.ToString());

            _writer.Write(s.Replace("dbo.fnHexStrToVarBin('NULL')", "NULL").Replace("'NULL'", "NULL"));
            _writer.AddSqlGo();

            if (bin.Length == 0)
            {
                _writer.Flush();
                rowCounter++;
                continue;
            }

            _writer.Write(bin);
            _writer.AddSqlGo();
            _writer.Flush();

            rowCounter++;
        }

        data.Close();

        if (!identityInsert)
        {
            return;
        }

        _writer.WriteLine("SET Identity_Insert [{1}].[{0}] OFF", tableName, schemaName);
        _writer.AddSqlGo();
    }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    public void Dispose()
    {
        Dispose(true);
        GC.SuppressFinalize(this);
    }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    protected virtual void Dispose(bool disposing)
    {
        if (!disposing)
        {
            return;
        }

        _writer.Flush();
        _writer?.Dispose();
    }
}