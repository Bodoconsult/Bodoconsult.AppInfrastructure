// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;
using Bodoconsult.App.Helpers;
using JobExecuter.Dal;
using JobExecuter.Dal.App;
using JobExecuter.Dal.JobMailer;
using JobExecuter.Dal.Model;
using JobExecuter.Test.Helpers;
using NUnit.Framework;

namespace JobExecuter.Test.ExecuterTests;

[TestFixture]
internal class SqlDatabaseScriptingJobTaskExecuterTests
{
    private readonly string _targetPath = Path.Combine(TestDataHelper.TempPath, "Scripts");

    public SqlDatabaseScriptingJobTaskExecuterTests()
    {
        FileSystemHelper.CreateDirectory(_targetPath);
    }

    [Test]
    public void RunJob_ValidConfiguration_RunsSuccessfully()
    {
        // Arrange 
        FileSystemHelper.CreateDirectory(_targetPath);

        var job = new Job
        {
            Name = "Sample for running a cmd batch file",
            Description = "Blubb",
            Timeout = 360
        };

        var cb = new SqlDatabaseScriptingJobTask
        {
            Name = "Script database",
            Description = "Script a database on a SqlServer instance",
            //ShadowingSourceDrive = "C:",
            //ShadowingTargetDrive = "H:",
            TargetFolder = _targetPath,
            Server = "BCGS03DS", //Globals.Instance.SqlServerForTests,
            Databases = [
                new DatabaseInfo
                {
                    Name = "Chinook",
                    TablesToScript = ["Album", "Artist"]
                }
            //    ,
            //    new DatabaseInfo
            //{
            //    Name = "VermoegenDb_Bodo",
            //    TablesToScript = ["Settings"]
            //}
                    ],
            Timeout = 360
        };


        //[new DatabaseInfo
        //{
        //    Name = "Chinook",
        //    TablesToScript = ["Album", "Artist"]
        //}],

        job.JobTasks.Add(cb);

        var jh = new JobHandler();

        var mailer = new FileJobMailer(Globals.Instance)
        {
            LogFileName = Path.Combine(_targetPath, "logfile1.log")
        };
        jh.Mailers.Add(mailer);

        jh.CurrentJob = job;

        // Act
        var result = jh.RunJob();

        // Assert
        Assert.That(result);
        Assert.That(jh.ErrorItems.Count == 0);
    }
}