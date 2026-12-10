//// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

//using Bodoconsult.App.Abstractions.Interfaces;

//namespace Bodoconsult.App.Test.Typography;

//[TestFixture]
//internal class ChartStyleTests
//{

//    [Test]
//    public void Clone_ValidChartSytle_PropsClonedCorrectly()
//    {
//        // Arrange 
//        var style = new ChartStyle();

//        // Act  
//        var clone = (ChartStyle)style.Clone();

//        // Assert
//        Assert.That(clone, Is.Not.Null);
//        Assert.That(clone, Is.Not.SameAs(style));
//        //Assert.That(clone, Is.EqualTo(style));


//        Assert.That(clone.ChartBackgroundColor, Is.Not.SameAs(style.ChartBackgroundColor));
//        Assert.That(clone.ChartBackgroundColor, Is.EqualTo(style.ChartBackgroundColor));
//    }


//}