// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Test.Helpers;
using NUnit.Framework;

namespace Bodoconsult.Text.Test.Documents;

[TestFixture]
internal class StringTableParserTests
{
    [Test]
    public void Ctor_ValidSetup_PropsSetCorrectly()
    {
        // Arrange 
        var dt = DataHelper.GetStringTable();

        // Act  
        var dtp = new StringTableParser(dt);

        // Assert
        Assert.That(dtp.DataTable, Is.Not.Null);
        Assert.That(dtp.Table, Is.Not.Null);
        Assert.That(dtp.Table.Columns, Is.Not.Null);
    }

    [Test]
    public void ParseColumns_ValidSetup_2ColumnsFound()
    {
        // Arrange 
        var dt = DataHelper.GetStringTable();

        var dtp = new StringTableParser(dt);

        // Act  
        dtp.ParseColumns();

        // Assert
        Assert.That(dtp.Table.Columns.Count, Is.EqualTo(2));
    }

    [Test]
    public void ParseColumns_ValidSetup_2RowsFound()
    {
        // Arrange 
        var dt = DataHelper.GetStringTable();

        var dtp = new StringTableParser(dt);
        dtp.ParseColumns();

        // Act  
        dtp.ParseRows();

        // Assert
        Assert.That(dtp.Table.Rows.Count, Is.EqualTo(2));
    }
}