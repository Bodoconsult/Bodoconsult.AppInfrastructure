// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.IO;
using System.Threading;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Helpers;
using Bodoconsult.Charting.Test.ChartSamples;
using Bodoconsult.Charting.Test.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Factories;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using NUnit.Framework;

// ReSharper disable InconsistentNaming

namespace Bodoconsult.Charting.Test.Charts;

[Apartment(ApartmentState.STA)]
[TestFixture]
public class SampleSurfaceChartTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Test]
    public void ExportChartAsPng_ValidChartDataWithLines_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChart_Export.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartData);
        c.ChartData.IsColormap = false;
        c.ChartData.IsHiddenLine = false;

        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    [Test]
    public void ExportChartAsPng_ValidChartDataNoColorMap_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChart_Export.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartData);
        c.ChartData.IsColormap = false;
        c.ChartData.GridlinePattern = TypoLinePatternEnum.DashDot;

        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);
            
        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    [Test]
    public void ExportChartAsPng_ValidChartDataNoColorMapInterpolate_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChart_Export.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartData);
        c.ChartData.IsColormap = false;

        c.ChartData.UseInterpolation = true;

        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    [Test]
    public void ExportChartAsPng_ValidChartDataWithColorMap_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChartColorMap_Export.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartData);
        c.ChartData.IsColormap = true;

        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    [Test]
    public void ExportChartAsPng_ShowPercentages_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChart_ExportPercentage.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartData);

        c.ChartData.XNumberFormat = "#,##0%";
        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }
}