// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.


using System.IO;
using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Test.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Factories;
using NUnit.Framework;

// ReSharper disable InconsistentNaming

namespace Bodoconsult.Charting.Test.ChartHandlerTests;

[TestFixture]

public class ChartHandler_NoDatabase_LowRes_Tests : BaseChartHandlerTests
{
    public ChartHandler_NoDatabase_LowRes_Tests()
    {
        HighResolution = false;
        UseDatabase = false;
        FileNameExt = "_LowRes";
    }


    [Test]
    public void Ctor_ValidSetup_PropertiesSetCorrectly()
    {
        // Arrange 
        var data = new Chart2DData(TestHelper.LoadDefaultChart2DStyle(HighResolution));
        var bitmapServiceFactory = new BitmapServiceFactory();

        // Act  
        var result = new Chart2DHandler(data, bitmapServiceFactory);

        // Assert
        Assert.That(result.ChartData, Is.SameAs(data));
    }

    [Test]
    public void BarChart_AsJpeg()
    {
        var fileName = Path.Combine(TestHelper.TestResultPath, "ScottPlott_BarChart.jpg");

        if (File.Exists(fileName)) File.Delete(fileName);

        var chartStyle = TestHelper.LoadDefaultChart2DStyle(HighResolution);
        chartStyle.Title = "Test portfolio";
        chartStyle.Copyright = "Testfirma";
        chartStyle.XLabel = "Anlageklassen";
        chartStyle.YLabel = "Anteil in %";

        var data = new Chart2DData(chartStyle)
        {
            FileName = fileName,
            ChartType = ChartType.BarChart,
            Quality = 60,
            XNumberFormat = "0%"
        };

        TestDataHelper.BarChartSample(UseDatabase, data);

        var bitmapServiceFactory = new BitmapServiceFactory();

        var x = new Chart2DHandler(data, bitmapServiceFactory);

        x.Export();

        TestHelper.StartFile(fileName);
    }
}