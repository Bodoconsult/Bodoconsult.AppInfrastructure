// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;
using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.ChartHandlers;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;

namespace Bodoconsult.App.Wpf.Charting.Test.ChartHandlers;

[Apartment(ApartmentState.STA)]
[TestFixture]
public class MeshWaterfallChartHandlerTests  
{
    private readonly string _tempPath = Path.GetTempPath();

    [Test]
    public void DrawChartToPng_Peak3D_ChartExported()
    {
        var fileName = Path.Combine(_tempPath, "chart3D_MeshZ_Export.png");
        FileSystemHelper.DeleteFile(fileName);

        var chart = new MeshWaterfallChartHandler(DataHelper.GetModel());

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
}