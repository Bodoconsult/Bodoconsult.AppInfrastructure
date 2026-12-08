// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using BodoFileTransfer.Business.DataHandling;
using BodoFileTransfer.Business.FolderHandling;
using BodoFileTransfer.Business.Interfaces;
using BodoFileTransfer.Test.App;
using BodoFileTransfer.Test.Helper;
using NUnit.Framework;

namespace BodoFileTransfer.Test;

[TestFixture]
public class FolderHandlerTests
{
    private readonly IBodoFileTransferAppGlobals _appGlobals = Globals.Instance;

    [Test]
    public void TestProcessAccounts()
    {
        // Arrange
        TestHelper.GetDummyDataHandler();

        var d = new Business.DataHandling.DataHandler(_appGlobals);

        var fh = new FolderHandler(d,  _appGlobals);

        // Act
        var result = fh.ProcessAccounts();


        // Assert
        Assert.That(result, Is.False);
    }

    [Test]
    public void TestSendSmtpMails()
    {
        // Arrange
        TestHelper.GetDummyDataHandler();

        var d = new DataHandler(_appGlobals);

        var fh = new FolderHandler(d,  _appGlobals);

        // Act
        var result = fh.ProcessAccounts();
        var result1 = fh.SendOutboundMails();

        // Assert
        Assert.That(result, Is.False);
    }
}