// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.Models;
using Bodoconsult.App.Wpf.Charting.Test.Data;
using System.Diagnostics;
using System.IO;
using Bodoconsult.App.Wpf.Charting.Test.ChartSamples;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;

// ReSharper disable InconsistentNaming

namespace Bodoconsult.App.Wpf.Charting.Test;

[TestFixture]
public class McpsSurfaceChartTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Apartment(ApartmentState.STA)]
    [Test]
    public void ExportChartAsPng_ValidChart_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_MonteCarloTimePathSurfaceChart_Export.png");

        var input = new McpsSurfaceChartInputData
        {
            ConstantValue = 5,
            Xmin = 9,
            Xmax = 12,
            Ymin = 1.4,
            Ymax = 1.6,
            TimePeriods = 10,
            Xspacing = 0.1,
            Yspacing = 0.1,
            NumberFormat = "#,##0.0",
            NumberFormatZ = "#,##0"
        };

        var c = new RealWorldSurfaceChart(input);

        DataHelper.SetModel(c.ChartStyle);

        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    [Explicit]
    [Test]
    public void TestExportChartAsXps()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_MonteCarloTimePathSurfaceChart_Export.xps");

        var input = new McpsSurfaceChartInputData
        {
            ConstantValue = 5,
            Xmin = 9,
            Xmax = 12,
            Ymin = 1.4,
            Ymax = 1.6,
            TimePeriods = 10,
            Xspacing = 0.1,
            Yspacing = 0.1,
            NumberFormat = "#,##0.0",
            NumberFormatZ = "#,##0"
        };

        var c = new RealWorldSurfaceChart(input);

        c.LoadGeneralData();
        c.CalculateValues();


        //var r = new ReportBase();
        //r.AddHeader("Surface chart", 1);

        //r.AddFigure(c.ExportChartAsStream(), "3D surface chart");


        //// Act
        //r.BuildReport();
        //r.SaveAsXps(fileName);

        ////Assert
        //Assert.That(File.Exists(fileName));
        //Process.Start(fileName);

    }
}