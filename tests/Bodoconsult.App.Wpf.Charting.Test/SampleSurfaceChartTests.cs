// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.IO;
using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.Test.ChartSamples;
using Bodoconsult.App.Wpf.Charting.Test.Data;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;

// ReSharper disable InconsistentNaming

namespace Bodoconsult.App.Wpf.Charting.Test;

[Apartment(ApartmentState.STA)]
[TestFixture]
public class SampleSurfaceChartTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Test]
    public void ExportChartAsPng_ValidChartData_ChartExported()
    {
        //Arrange
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChart_Export.png");

        var c = new SampleSurfaceChart();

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
        var fileName = Path.Combine(_tempPath, "chart3D_SampleSurfaceChart_ExportPercentage.png");

        var c = new SampleSurfaceChart();

        DataHelper.SetModel(c.ChartStyle);

        c.ChartStyle.XAxisNumberformat = "#,##0%";
        c.LoadGeneralData();
        c.CalculateValues();

        // Act
        c.ExportChartAsPng(fileName);

        //Assert
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }
}