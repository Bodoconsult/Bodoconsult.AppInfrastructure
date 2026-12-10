// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Factories;
using Bodoconsult.Charting.Test.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Factories;
using NUnit.Framework;

namespace Bodoconsult.Charting.Test.FactoryTests;

[TestFixture]
internal class Chart2DHandlerFactoryTests
{
    [Test]
    public void CreateInstance_validSetup_InstanceCreated()
    {
        // Arrange 
        var bitmapServiceFactory = new BitmapServiceFactory();
        var factory = new Chart2DHandlerFactory(bitmapServiceFactory);


        var data = new Chart2DData(TestHelper.LoadDefaultChart2DStyle());

        // Act  
        var result = factory.CreateInstance(data);

        // Assert
        Assert.That(result, Is.Not.Null);
        Assert.That(result.ChartData, Is.Not.Null);
    }

}

[TestFixture]
internal class Chart3DHandlerFactoryTests
{
    [Test]
    public void CreateInstance_ValidSetupSurfaceChart_InstanceCreated()
    {
        // Arrange 
        var bitmapServiceFactory = new BitmapServiceFactory();
        var factory = new Chart3DHandlerFactory(bitmapServiceFactory);


        var data = new Chart3DData(TestHelper.LoadDefaultChart3DStyle());

        // Act  
        var result = factory.CreateInstance(data, Chart3DTypeEnum.SurfaceChart);

        // Assert
        Assert.That(result, Is.Not.Null);
        Assert.That(result.ChartData, Is.Not.Null);
        Assert.That(result.GetType(), Is.TypeOf(typeof(SurfaceChartHandler)));
    }

    [Test]
    public void CreateInstance_ValidSetupSurfaceWaterfallChart_InstanceCreated()
    {
        // Arrange 
        var bitmapServiceFactory = new BitmapServiceFactory();
        var factory = new Chart3DHandlerFactory(bitmapServiceFactory);


        var data = new Chart3DData(TestHelper.LoadDefaultChart3DStyle());

        // Act  
        var result = factory.CreateInstance(data, Chart3DTypeEnum.SurfaceWaterfallChart);

        // Assert
        Assert.That(result, Is.Not.Null);
        Assert.That(result.ChartData, Is.Not.Null);
        Assert.That(result.GetType(), Is.TypeOf(typeof(SurfaceWaterfallChartHandler)));
    }

    [Test]
    public void CreateInstance_ValidSetupMeshChart_InstanceCreated()
    {
        // Arrange 
        var bitmapServiceFactory = new BitmapServiceFactory();
        var factory = new Chart3DHandlerFactory(bitmapServiceFactory);


        var data = new Chart3DData(TestHelper.LoadDefaultChart3DStyle());

        // Act  
        var result = factory.CreateInstance(data, Chart3DTypeEnum.MeshChart);

        // Assert
        Assert.That(result, Is.Not.Null);
        Assert.That(result.ChartData, Is.Not.Null);
        Assert.That(result.GetType(), Is.TypeOf(typeof(MeshChartHandler)));
    }

    [Test]
    public void CreateInstance_ValidSetupMeshWaterfallChart_InstanceCreated()
    {
        // Arrange 
        var bitmapServiceFactory = new BitmapServiceFactory();
        var factory = new Chart3DHandlerFactory(bitmapServiceFactory);


        var data = new Chart3DData(TestHelper.LoadDefaultChart3DStyle());

        // Act  
        var result = factory.CreateInstance(data, Chart3DTypeEnum.MeshWaterfallChart);

        // Assert
        Assert.That(result, Is.Not.Null);
        Assert.That(result.ChartData, Is.Not.Null);
        Assert.That(result.GetType(), Is.TypeOf(typeof(MeshWaterfallChartHandler)));
    }
}