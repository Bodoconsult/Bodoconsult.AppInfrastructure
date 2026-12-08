// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Backup;
using JobExecuter.Dal;
using JobExecuter.Dal.Enums;
using JobExecuter.Dal.JobMailer;
using JobExecuter.Dal.Model;
using NUnit.Framework;
using System.IO;
using Bodoconsult.App.Helpers;
using JobExecuter.Dal.App;
using JobExecuter.Test.Helpers;

namespace JobExecuter.Test.ExecuterTests;

[TestFixture]
internal class BackupBatchExecuterTests
{
    private readonly string _sourcePath = Path.Combine(TestDataHelper.TempPath, "SourcePath");
    private readonly string _targetPath = Path.Combine(TestDataHelper.TempPath, "BackupPath");

    public BackupBatchExecuterTests()
    {
        FileSystemHelper.CreateDirectory(_sourcePath);
        FileSystemHelper.CreateDirectory(_targetPath);
    }

    [Test]
    public void RunJob_ValidConfiguration_RunsSuccessfully()
    {
        // Arrange 
        var filename = Path.Combine(_sourcePath, "FileToBackup.txt");

        if (!File.Exists(filename))
        {
            File.Create(filename).Dispose();
        }

        var job = new Job
        {
            Name = "Sample for running a cmd batch file",
            Description = "Blubb",
            Timeout = 120
        };

        var cb = new BackupBatchJobTask
        {
            Name = "Backup file system",
            Description = "Take a backup of a filesystem folder using diskshadowing if needed and keeping old backups for a certain amount of time depending on the backup mode",
            //ShadowingSourceDrive = "C:",
            //ShadowingTargetDrive = "H:",
            GetAliveFolder = Path.GetTempPath(),
        };

        cb.BackupTargets.Add(new BackupTargetSettings
        {
            BackupMode = BackupModeEnum.Simple,
            Count = 5,
            Logfile = Path.Combine(_targetPath, "logfile.log"),
            Source = _sourcePath,
            Target = _targetPath,
            Thread = 1
        });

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