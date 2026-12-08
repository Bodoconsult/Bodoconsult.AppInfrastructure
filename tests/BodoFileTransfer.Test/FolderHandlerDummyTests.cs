// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Logging;
using BodoFileTransfer.Business.FolderHandling;
using BodoFileTransfer.Business.Interfaces;
using BodoFileTransfer.Test.App;
using BodoFileTransfer.Test.Helper;
using NUnit.Framework;

namespace BodoFileTransfer.Test;

[TestFixture]
public class FolderHandlerDummyTests
{
    private readonly IBodoFileTransferAppGlobals _appGlobals = Globals.Instance;

    [Test]
    public void TestProcessAccounts()
    {
        // Arrange
        var d = TestHelper.GetDummyDataHandler();

        var logger = AppLoggerExtensions.GetFakeAppLoggerProxy();

        var fh = new FolderHandler(d,  _appGlobals);

        // Act
        var result = fh.ProcessAccounts();


        // Assert
        Assert.That(result, Is.False);
    }

    [Test]
    public void TestProcessImapAccounts()
    {
        // Arrange
        var d = TestHelper.GetDummyDataHandler();

        var logger = AppLoggerExtensions.GetFakeAppLoggerProxy();

        var fh = new FolderHandler(d,  _appGlobals);

        // Act
        var result = fh.ProcessImapAccounts();


        // Assert
        Assert.That(result, Is.False);
    }

    [Test]
    public void TestCompleteWorkFlow()
    {
        // Arrange
        var d = TestHelper.GetDummyDataHandler();

        var logger = AppLoggerExtensions.GetFakeAppLoggerProxy();

        var fh = new FolderHandler(d,  _appGlobals);

        // Act
        var result = fh.ProcessImapAccounts();
        var result1 = fh.ProcessAccounts();

        // Assert
        Assert.That(result, Is.False);
        Assert.That(result1, Is.False);
    }

    [Test]
    public void TestSendSmtpMails()
    {
        // Arrange
        var d = TestHelper.GetDummyDataHandler();

        var logger = AppLoggerExtensions.GetFakeAppLoggerProxy();

        var fh = new FolderHandler(d,  _appGlobals);

        var result = fh.ProcessImapAccounts();
        var result1 = fh.ProcessAccounts();

        Assert.That(result, Is.False);
        Assert.That(result1, Is.False);

        // Act
        var sendResult = fh.SendOutboundMails();


        // Assert
        Assert.That(sendResult);
    }
}