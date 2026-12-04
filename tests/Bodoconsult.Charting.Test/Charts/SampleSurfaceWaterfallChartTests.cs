// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Helpers;
using Bodoconsult.Charting.Test.ChartSamples;
using Bodoconsult.Charting.Test.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Factories;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using NUnit.Framework;
using System.IO;
using System.Threading;

namespace Bodoconsult.Charting.Test.Charts;

[Apartment(ApartmentState.STA)]
[TestFixture]
public class SampleSurfaceWaterfallChartTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Test]
    public void ExportChartAsPng_ValidChartData_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceWaterfallChart_Export.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceWaterfallChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartStyle);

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
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceWaterfallChart_ExportPercentage.png");

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new SampleSurfaceWaterfallChart(bitmapServiceFactory);

        DataHelper.SetModel(c.ChartStyle);

        c.ChartStyle.XNumberFormat = "#,##0%";
        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }
}