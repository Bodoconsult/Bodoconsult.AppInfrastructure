Bodoconsult.App.Wpf.Charting
===========================

# Overview

# Use an IChartHandler implementation

IChartHandler implementations like SurfaceChartHandler are helpful with real world data. The data has to be loaded in the ChartStyle.DataSeries.PointArray property. In the following samples this happens in DataHelper.GetModel():

``` csharp
private readonly string _tempPath = Path.GetTempPath();

[Test]
public void DrawChartToPng_Peak3D_ChartExported()
{
    var fileName = Path.Combine(_tempPath, "chart3D_Surface_Export.png");
    FileSystemHelper.DeleteFile(fileName);

    var chart = new SurfaceChartHandler(DataHelper.GetModel());

    // Act
    chart.DrawChartToPng(fileName);

    // Assert
    Wait.Until(() => File.Exists(fileName));
    Assert.That(File.Exists(fileName));
    FileSystemHelper.RunInDebugMode(fileName);
}
```

There are currently the following IChartHandler implementations:

-   SurfaceChartHandler

-   SurfaceWaterfallChartHandler (currently waterfall is not yet implemented)

-   MeshChartHandler

-   MeshWaterfallChartHandler

# Implementing IChart

One main purpose of implementing IChart may be to visualize a math formula. Use method CalculateValues() to implement your math formula there

Antoher purpose of implementing IChart may be to visualize real world data in a special  manner. Inject the real world data in your implementation class and process them in the method CalculateValues().

There are the follwoing base classes for IChart implementations:

-   BaseSurfaceChart

-   BaseSurfaceWaterfallChart (currently waterfall is not yet implemented)

-   BaseMeshChart

-   BaseMeshWaterfallChart

For your math formulas use DataSeries.XLimitMin, DataSeries.XSpacing and DataSeries.XNumber for datapoint generation on the x-axis and DataSeries.YLimitMin, DataSeries.YSpacing and DataSeries.YNumber.
See SampleSurfaceChart.CalculateValues() for an example


 DataSeries.YLimitMin

## Chart implementation

The SampleSurfaceChart class uses abstract BaseSurfaceChart class as base class to visualize a math formula:

``` csharp
/// <summary>
/// Sample implementation of a surface chart
/// </summary>
public class SampleSurfaceChart: BaseSurfaceChart
{
    /// <summary>
    /// Load values general data needed to draw the chart
    /// </summary>
    public override void LoadGeneralData()
    {
        ChartStyle.Xmin = -3;
        ChartStyle.Xmax = 3;
        ChartStyle.Ymin = -3;
        ChartStyle.Ymax = 3;
        ChartStyle.Zmin = -8;
        ChartStyle.Zmax = 8;
        ChartStyle.XTick = 1;
        ChartStyle.YTick = 1;
        ChartStyle.ZTick = 4;
        ChartStyle.XSpacing = 0.2;
        ChartStyle.YSpacing = 0.2;
            
        base.LoadGeneralData();
    }

    /// <summary>
    /// Calculate the z-axis values for the 3D chart. May be overwritten for implementing own formulas or loading real world data
    /// </summary>
    public override void CalculateValues()
    {
        var pts = new Point3D[ChartStyle.XNumber, ChartStyle.YNumber];
        
        for (var i = 0; i < ChartStyle.XNumber; i++)
        {
            for (var j = 0; j < ChartStyle.YNumber; j++)
            {
                var x = ChartStyle.XLimitMin + i * ChartStyle.XSpacing;
                var y = ChartStyle.YLimitMin + j * ChartStyle.YSpacing;
                var z = 3 * Math.Pow(1 - x, 2) * Math.Exp(-x * x - (y + 1) * (y + 1)) - 10 *
                    // ReSharper disable once PossibleLossOfFraction
                    (0.2 * x - Math.Pow(x, 3) - Math.Pow(y, 5)) * Math.Exp(-x * x - y * y) - 1 / 3 *
                    Math.Exp(-(x + 1) * (x + 1) - y * y);
                pts[i, j] = new Point3D(x, y, z);
            }
        }
        
        ds.PointArray = pts;
    }
}
```

The following code shows how to use the SampleSurface class:

``` csharp
[Test]
public void ExportChartAsPng_ValidChartData_ChartExported()
{
    //Arrange
    const string fileName = @"C:\temp\chart3D_Peak3DChart_Export.Png";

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
```

``` csharp

```

``` csharp

```

# About us

Bodoconsult <http://www.bodoconsult.de> is a Munich based software company from Germany.

Robert Leisner is senior software developer at Bodoconsult. See his profile on <http://www.bodoconsult.de/Curriculum_vitae_Robert_Leisner.pdf>.

