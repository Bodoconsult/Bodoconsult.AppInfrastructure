// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.ChartBuilders;
using Bodoconsult.App.Wpf.Charting.Models;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;
using Bodoconsult.App.Wpf.Services;
using System.Diagnostics;
using System.IO;
using System.Windows.Media.Animation;
using Bodoconsult.App.Wpf.Charting.ChartHandlers;

// ReSharper disable InconsistentNaming

namespace Bodoconsult.App.Wpf.Charting.Test.ChartHandlers;

[Apartment(ApartmentState.STA)]
[TestFixture]
public class SurfaceChartHandlerTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Test]
    public void DrawChartToPng_Peak3D_ChartExported()
    {
        var fileName = Path.Combine(_tempPath, "chart3D_Surface_Export.png");
        FileSystemHelper.DeleteFile(fileName);

        var chart = new SurfaceChartHandler(DataHelper.GetModel());

        //chart.ChartStyle.Elevation = -30;
        //chart.ChartStyle.Azimuth = -80;
        //chart.ChartStyle.DataAreaBackground = Brushes.Red;

        //Debug.Print(chart.ChartStyle.Elevation.ToString(CultureInfo.InvariantCulture));
        //Debug.Print(chart.ChartStyle.Azimuth.ToString(CultureInfo.InvariantCulture));

        // Act
        chart.DrawChartToPng(fileName);

        // Assert
        Wait.Until(() => File.Exists(fileName));
        Assert.That(File.Exists(fileName));
        FileSystemHelper.RunInDebugMode(fileName);
    }

    //[Test]
    //public void DrawChartToPng_Histogram_ChartExported()
    //{
    //    const string fileName = @"C:\temp\chart3D_Export_Histogram.png";
    //    FileSystemHelper.DeleteFile(fileName);

    //    var chart = new SurfaceChartHandler(DataHelper.GetModelHisto());

    //    //chart.ChartStyle.Elevation = -30;
    //    //chart.ChartStyle.Azimuth = -80;
    //    //chart.ChartStyle.DataAreaBackground = Brushes.Red;

    //    //Debug.Print(chart.ChartStyle.Elevation.ToString(CultureInfo.InvariantCulture));
    //    //Debug.Print(chart.ChartStyle.Azimuth.ToString(CultureInfo.InvariantCulture));

    //    // Act
    //    chart.DrawChartToPng(fileName);

    //    // Assert
    //    Wait.Until(() => File.Exists(fileName));
    //    Assert.That(File.Exists(fileName));
    //    FileSystemHelper.RunInDebugMode(fileName);
    //}
}