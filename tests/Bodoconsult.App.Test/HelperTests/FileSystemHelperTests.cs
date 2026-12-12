// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Helpers;

namespace Bodoconsult.App.Test.HelperTests;

[TestFixture]
internal class FileSystemHelperTests
{
    [Test]
    public void CreateDirectory_MimimumUncPathEndsWithBackslash_ReturnsFalse()
    {
        // Arrange 
        const string uncPath = "\\\\192.168.10.111\\SqlBackup\\";

        // Act  
        var result = FileSystemHelper.CreateDirectory(uncPath);

        // Assert
        Assert.That(result, Is.False);
    }

    [Test]
    public void CreateDirectory_MimimumUncPath_ReturnsFalse()
    {
        // Arrange 
        const string uncPath = "\\\\192.168.10.111\\SqlBackup";

        // Act  
        var result = FileSystemHelper.CreateDirectory(uncPath);

        // Assert
        Assert.That(result, Is.False);
    }

}