// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Extensions;

namespace Bodoconsult.App.Test.Extensions;

[TestFixture]
internal class DoubleExtensionsTests
{
    [Test]
    public void AsSqlString_Number_Returns5001()
    {
        // Arrange 
        const double value = 5001;

        // Act  
        var result = value.AsSqlString();

        // Assert
        Assert.That(result, Is.EqualTo("5001"));
    }

    [Test]
    public void AsSqlString_NumberWithDecimals_Returns5001Dot00()
    {
        // Arrange 
        const double value = 5001.01;

        // Act  
        var result = value.AsSqlString("0.00");

        // Assert
        Assert.That(result, Is.EqualTo("5001.01"));
    }

    [Test]
    public void FromCmToPoint_NumberWith1pt_Returns1()
    {
        // Arrange 
        const double value = 1 * TypoThickness.LineWidth1Pt;

        // Act  
        var result = value.FromCmToPoint();

        // Assert
        Assert.That(result, Is.EqualTo("1"));
    }

    [Test]
    public void FromCmToPoint_NumberWith2pt_Returns2()
    {
        // Arrange 
        const double value = 2 * TypoThickness.LineWidth1Pt;

        // Act  
        var result = value.FromCmToPoint();

        // Assert
        Assert.That(result, Is.EqualTo("2"));
    }

    [Test]
    public void FromCmToPoint_NumberWith3pt_Returns3()
    {
        // Arrange 
        const double value = 3 * TypoThickness.LineWidth1Pt;

        // Act  
        var result = value.FromCmToPoint();

        // Assert
        Assert.That(result, Is.EqualTo("3"));
    }
}