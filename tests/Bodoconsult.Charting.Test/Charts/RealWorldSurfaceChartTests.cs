// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.IO;
using System.Threading;
using Bodoconsult.App.Helpers;
using Bodoconsult.Charting.Test.ChartSamples;
using Bodoconsult.Charting.Test.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Factories;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using NUnit.Framework;

// ReSharper disable InconsistentNaming

namespace Bodoconsult.Charting.Test.Charts;

[TestFixture]
public class RealWorldSurfaceChartTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Apartment(ApartmentState.STA)]
    [Test]
    public void ExportChartAsPng_ValidChart_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_RealWorldSurfaceChart_Export.png");

        //var input = new McpsSurfaceChartInputData
        //{
        //    ConstantValue = 5,
        //    Xmin = 9,
        //    Xmax = 12,
        //    Ymin = 1.4,
        //    Ymax = 1.6,
        //    TimePeriods = 10,
        //    Xspacing = 0.1,
        //    Yspacing = 0.1,
        //    NumberFormat = "#,##0.0",
        //    NumberFormatZ = "#,##0"
        //};

        var data = DataHelper.GetHistoPointArray();

        IBitmapServiceFactory bitmapServiceFactory = new BitmapServiceFactory();
        var c = new RealWorldSurfaceChart(data, bitmapServiceFactory)
        {
            ChartData =
            {
                XTickDistance = 200,
                YTickDistance = 0.1,
                XSpacing = 200,
                YSpacing = 0.1,
                YNumberFormat = "#,##0.0"
            }
        };

        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    //[Explicit]
    //[Test]
    //public void TestExportChartAsXps()
    //{
    //    // Arrange
    //    var fileName = Path.Combine(_tempPath, "chart3D_MonteCarloTimePathSurfaceChart_Export.xps");

    //    var input = new McpsSurfaceChartInputData
    //    {
    //        ConstantValue = 5,
    //        Xmin = 9,
    //        Xmax = 12,
    //        Ymin = 1.4,
    //        Ymax = 1.6,
    //        TimePeriods = 10,
    //        Xspacing = 0.1,
    //        Yspacing = 0.1,
    //        NumberFormat = "#,##0.0",
    //        NumberFormatZ = "#,##0"
    //    };

    //    var c = new RealWorldSurfaceChart(input);

    //    c.LoadGeneralData();
    //    c.CalculateValues();


    //    var r = new ReportBase();
    //    r.AddHeader("Surface chart", 1);

    //    r.AddFigure(c.ExportChartAsStream(), "3D surface chart");


    //    // Act
    //    r.BuildReport();
    //    r.SaveAsXps(fileName);

    //    //Assert
    //    Assert.That(File.Exists(fileName));
    //    Process.Start(fileName);

    //}
}