// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;
using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.Test.ChartSamples;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;

namespace Bodoconsult.App.Wpf.Charting.Test.Charts;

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

        var c = new SampleSurfaceWaterfallChart();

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

        var c = new SampleSurfaceWaterfallChart();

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