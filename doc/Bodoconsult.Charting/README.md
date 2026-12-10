Bodoconsult.Charting
============================

# Overview

>   [Creating 2D charts](#creating-2d-charts)

>>   [Chart data input](#chart-data-input)

>>   [Styling the charts](#styling-the-charts)

>>   [Line charts](#line-chart)

>>   [Bar chart](#bar-chart)

>>   [Column chart](#column-chart)

>>   [Stacked bar chart](#stacked-bar-chart)

>>   [Stacked column chart](#stacked-column-chart)

>>   [Stacked column chart 100 percent](#stacked-column-chart-100)

>>   [Pie chart](#pie-chart)

>>   [Point chart](#point-chart-risk-return-chart-in-finance)

>   [Creating 3D charts](#creating-3d-charts)

>>  [Use an IChart3DHandler implementation](#use-an-ichart3dhandler-implementation)

>>  [Implementing IChart3D](#implementing-ichart3d)


>   [Using Bodoconsult.Charting in a DI container environment](#using-bodoconsultcharting-in-a-di-container-environment)

>   [Extension methods for charting](#extension-methods-for-charting)

## What does Bodoconsult.Charting library

Bodoconsult.Charting is a library for creating charts from database data. 

Here a sample chart created with Bodoconsult.Charting:

![Sample for stacked column chart 100%](../../images/StackedColumn100Chart.png)

The workflow for using the library is generally as follows:

1. Getting data as DataTable from a database
2. Create a Chart2DData object to make general settings for the chart and load the data from the DataTable as list of IChartItemData items 
3. Create a Chart2DHandler and deliver the Chart2DData object to it
4. Export the data to a file

To work properly the DataTable objects must have a certain logical structure depending on the type of chart you want to create.

## How to use the library

The source code contains NUnit test classes the following source code is extracted from. The samples below show the most helpful use cases for the library.

# Creating 2D charts

## Chart data input

All chart types require a IList<IChartItemData> as input.

The following classes are implementing IChartItemData currently: 

-   ChartItemData

-   PieChartItemData

-   PointChartItemData 

See the description for each chart type below for the required type of data input.

## Styling the charts

Chart styling is based on the class Chart2DStyle from the library Bodoconsult.App.Abstractions you can download via Nuget. See the following code fragments for how chart styling is done in the test project.


``` csharp
public static class TestHelper
{
 ...
    
    /// <summary>
    /// Load a default style for the charts
    /// </summary>
    /// <param name="highResolution"></param>
    public static IChart2DStyle LoadDefaultChartStyle(bool highResolution = false)
    {
        var chartStyle = GlobalValues.DefaultTypography().ChartStyle;

        if (highResolution)
        {
            chartStyle.Width = 4500;
            chartStyle.Height = 2781;
            chartStyle.FontSize = 12;
        }

        chartStyle.CopyrightFontSizeDelta = 0.6F;
        chartStyle.BackgroundColor = TypoColors.Transparent;

        //chartStyle.AxisLineColor = Color.DarkBlue;
        //chartStyle.BackGradientStyle = GradientStyle.TopBottom;
        //chartStyle.BackgroundColor = Color.White;
        //chartStyle.BackgroundSecondColor = Color.LightBlue;
        //chartStyle.CopyrightFontSizeDelta = 0.6F;

        chartStyle.Copyright = "(c) Testfirma";

        return chartStyle;
    }
    
...
}
```

``` csharp
public static class GlobalValues
{
    /// <summary>
    /// Get a elegant default typography
    /// </summary>
    /// <returns></returns>
    public static ITypography DefaultTypography()
    {
        var typography = new ElegantTypographyPageHeader("Arial", "Arial", "Arial")
        {
            ChartStyle =
            {
                Width = 750,
                Height = 464,
                FontSize = 10,
                BackGradientStyle = GradientStyle.TopBottom,
            }
        };

        return typography;
    }
}
```



## Line chart

### Sample image

![Sample for a line chart](../../images/LineChart.png)

### Chart data

ChartItemData class

``` csharp
/// <summary>
/// Data items for line charts, stacked bar charts and others.
/// </summary>
public class ChartItemData : IChartItemData
{
    /// <summary>
    /// Value for the x axis
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Value for the data series 1
    /// </summary>
    public double YValue1 { get; set; }
    /// <summary>
    /// Value for the data series 2
    /// </summary>
    public double YValue2 { get; set; }
    /// <summary>
    /// Value for the data series 3
    /// </summary>
    public double YValue3 { get; set; }
    /// <summary>
    /// Value for the data series 4
    /// </summary>
    public double YValue4 { get; set; }
    /// <summary>
    /// Value for the data series 5
    /// </summary>
    public double YValue5 { get; set; }
    /// <summary>
    /// Value for the data series 6
    /// </summary>
    public double YValue6 { get; set; }
    /// <summary>
    /// Value for the data series 7
    /// </summary>
    public double YValue7 { get; set; }
    /// <summary>
    /// Value for the data series 8
    /// </summary>
    public double YValue8 { get; set; }
    /// <summary>
    /// Value for the data series 9
    /// </summary>
    public double YValue9 { get; set; }
    /// <summary>
    /// Value for the data series 10
    /// </summary>
    public double YValue10 { get; set; }

    /// <summary>
    /// Are x axis values dates?
    /// </summary>
    public bool IsDate { get; set; }

    /// <summary>
    /// Label to show for the item. May be null. If null, the XValue is used as label.
    /// </summary>
    public string Label  { get; set; }
}
```

### Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_LineChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle(HighResolution);
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Anlageklassen";
chartStyle.YLabel = "Anteilswert";

var data = new Chart2DData(chartStyle)
{
    FileName = fileName,
    ChartType = ChartType.LineChart,
    XNumberFormat = "dd.MM.yyyy"
    //PaperColor = Color.Red
};

data.PropertiesToUseForChart.Add("XValue");
data.PropertiesToUseForChart.Add("YValue1");
data.PropertiesToUseForChart.Add("YValue2");
data.PropertiesToUseForChart.Add("YValue3");

data.LabelsForSeries.Add("Aktien");
data.LabelsForSeries.Add("Renten");
data.LabelsForSeries.Add("Liquidität");

TestDataHelper.ChartSample(UseDatabase, data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();
```

# Bar chart

## Sample image

![Sample for bar chart](../../images/BarChart.png)

## Chart data

ChartItemData class

``` csharp
/// <summary>
/// Data items for line charts, stacked bar charts and others.
/// </summary>
public class ChartItemData : IChartItemData
{
    /// <summary>
    /// Value for the x axis
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Value for the data series 1
    /// </summary>
    public double YValue1 { get; set; }
    /// <summary>
    /// Value for the data series 2
    /// </summary>
    public double YValue2 { get; set; }
    /// <summary>
    /// Value for the data series 3
    /// </summary>
    public double YValue3 { get; set; }
    /// <summary>
    /// Value for the data series 4
    /// </summary>
    public double YValue4 { get; set; }
    /// <summary>
    /// Value for the data series 5
    /// </summary>
    public double YValue5 { get; set; }
    /// <summary>
    /// Value for the data series 6
    /// </summary>
    public double YValue6 { get; set; }
    /// <summary>
    /// Value for the data series 7
    /// </summary>
    public double YValue7 { get; set; }
    /// <summary>
    /// Value for the data series 8
    /// </summary>
    public double YValue8 { get; set; }
    /// <summary>
    /// Value for the data series 9
    /// </summary>
    public double YValue9 { get; set; }
    /// <summary>
    /// Value for the data series 10
    /// </summary>
    public double YValue10 { get; set; }

    /// <summary>
    /// Are x axis values dates?
    /// </summary>
    public bool IsDate { get; set; }

    /// <summary>
    /// Label to show for the item. May be null. If null, the XValue is used as label.
    /// </summary>
    public string Label  { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_BarChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle(HighResolution);
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Anlageklassen";
chartStyle.YLabel = "Anteil in %";

var data = new Chart2DData(chartStyle)
{
    FileName = fileName,
    ChartType = ChartType.BarChart,
    XNumberFormat = "0%"
};

TestDataHelper.BarChartSample(UseDatabase, data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();

TestHelper.StartFile(fileName);
```

# Column chart

## Sample image

![Sample for column chart](../../images/ColumnChart.png)

## Chart data

ChartItemData class

``` csharp
/// <summary>
/// Data items for line charts, stacked bar charts and others.
/// </summary>
public class ChartItemData : IChartItemData
{
    /// <summary>
    /// Value for the x axis
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Value for the data series 1
    /// </summary>
    public double YValue1 { get; set; }
    /// <summary>
    /// Value for the data series 2
    /// </summary>
    public double YValue2 { get; set; }
    /// <summary>
    /// Value for the data series 3
    /// </summary>
    public double YValue3 { get; set; }
    /// <summary>
    /// Value for the data series 4
    /// </summary>
    public double YValue4 { get; set; }
    /// <summary>
    /// Value for the data series 5
    /// </summary>
    public double YValue5 { get; set; }
    /// <summary>
    /// Value for the data series 6
    /// </summary>
    public double YValue6 { get; set; }
    /// <summary>
    /// Value for the data series 7
    /// </summary>
    public double YValue7 { get; set; }
    /// <summary>
    /// Value for the data series 8
    /// </summary>
    public double YValue8 { get; set; }
    /// <summary>
    /// Value for the data series 9
    /// </summary>
    public double YValue9 { get; set; }
    /// <summary>
    /// Value for the data series 10
    /// </summary>
    public double YValue10 { get; set; }

    /// <summary>
    /// Are x axis values dates?
    /// </summary>
    public bool IsDate { get; set; }

    /// <summary>
    /// Label to show for the item. May be null. If null, the XValue is used as label.
    /// </summary>
    public string Label  { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_ColumnChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle(HighResolution);
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Anlageklassen";
chartStyle.YLabel = "Anteil in %";

var data = new Chart2DData(chartStyle)
{
    FileName = fileName,
    ChartType = ChartType.ColumnChart,
    YNumberFormat = "0.00"
};

TestDataHelper.BarChartSample(UseDatabase, data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();

TestHelper.StartFile(fileName);
```

# Stacked bar chart

## Sample image

![Sample for stacked bar chart](../../images/StackedBarChart.png)

## Chart data

ChartItemData class

``` csharp
/// <summary>
/// Data items for line charts, stacked bar charts and others.
/// </summary>
public class ChartItemData : IChartItemData
{
    /// <summary>
    /// Value for the x axis
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Value for the data series 1
    /// </summary>
    public double YValue1 { get; set; }
    /// <summary>
    /// Value for the data series 2
    /// </summary>
    public double YValue2 { get; set; }
    /// <summary>
    /// Value for the data series 3
    /// </summary>
    public double YValue3 { get; set; }
    /// <summary>
    /// Value for the data series 4
    /// </summary>
    public double YValue4 { get; set; }
    /// <summary>
    /// Value for the data series 5
    /// </summary>
    public double YValue5 { get; set; }
    /// <summary>
    /// Value for the data series 6
    /// </summary>
    public double YValue6 { get; set; }
    /// <summary>
    /// Value for the data series 7
    /// </summary>
    public double YValue7 { get; set; }
    /// <summary>
    /// Value for the data series 8
    /// </summary>
    public double YValue8 { get; set; }
    /// <summary>
    /// Value for the data series 9
    /// </summary>
    public double YValue9 { get; set; }
    /// <summary>
    /// Value for the data series 10
    /// </summary>
    public double YValue10 { get; set; }

    /// <summary>
    /// Are x axis values dates?
    /// </summary>
    public bool IsDate { get; set; }

    /// <summary>
    /// Label to show for the item. May be null. If null, the XValue is used as label.
    /// </summary>
    public string Label  { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_StackedBarChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle();
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Anlageklassen";
chartStyle.YLabel = "Anteilswert";

var data = new Chart2DData(chartStyle);

var dt = TestHelper.GetDataTable("StackedBarChart.xml");
ChartHelper.DataTableToChartItemData(dt, "", data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();

TestHelper.StartFile(fileName);
```

# Stacked column chart

## Sample image

![Sample for stacked column chart](../../images/StackedColumnChart.png)

## Chart data

ChartItemData class

``` csharp
/// <summary>
/// Data items for line charts, stacked bar charts and others.
/// </summary>
public class ChartItemData : IChartItemData
{
    /// <summary>
    /// Value for the x axis
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Value for the data series 1
    /// </summary>
    public double YValue1 { get; set; }
    /// <summary>
    /// Value for the data series 2
    /// </summary>
    public double YValue2 { get; set; }
    /// <summary>
    /// Value for the data series 3
    /// </summary>
    public double YValue3 { get; set; }
    /// <summary>
    /// Value for the data series 4
    /// </summary>
    public double YValue4 { get; set; }
    /// <summary>
    /// Value for the data series 5
    /// </summary>
    public double YValue5 { get; set; }
    /// <summary>
    /// Value for the data series 6
    /// </summary>
    public double YValue6 { get; set; }
    /// <summary>
    /// Value for the data series 7
    /// </summary>
    public double YValue7 { get; set; }
    /// <summary>
    /// Value for the data series 8
    /// </summary>
    public double YValue8 { get; set; }
    /// <summary>
    /// Value for the data series 9
    /// </summary>
    public double YValue9 { get; set; }
    /// <summary>
    /// Value for the data series 10
    /// </summary>
    public double YValue10 { get; set; }

    /// <summary>
    /// Are x axis values dates?
    /// </summary>
    public bool IsDate { get; set; }

    /// <summary>
    /// Label to show for the item. May be null. If null, the XValue is used as label.
    /// </summary>
    public string Label  { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_StackedColumnChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle();
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Anlageklassen";
chartStyle.YLabel = "Anteilswert";

var data = new Chart2DData(chartStyle)
{
    FileName = fileName,
    ChartType = ChartType.StackedColumnChart
};

var dt = TestHelper.GetDataTable("StackedColumnChart.xml");
ChartHelper.DataTableToChartItemData(dt, "", data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();

TestHelper.StartFile(fileName);
```

# Stacked column chart 100%

## Sample image

![Sample for stacked column chart 100%](../../images/StackedColumn100Chart.png)

## Chart data

ChartItemData class

``` csharp
/// <summary>
/// Data items for line charts, stacked bar charts and others.
/// </summary>
public class ChartItemData : IChartItemData
{
    /// <summary>
    /// Value for the x axis
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Value for the data series 1
    /// </summary>
    public double YValue1 { get; set; }
    /// <summary>
    /// Value for the data series 2
    /// </summary>
    public double YValue2 { get; set; }
    /// <summary>
    /// Value for the data series 3
    /// </summary>
    public double YValue3 { get; set; }
    /// <summary>
    /// Value for the data series 4
    /// </summary>
    public double YValue4 { get; set; }
    /// <summary>
    /// Value for the data series 5
    /// </summary>
    public double YValue5 { get; set; }
    /// <summary>
    /// Value for the data series 6
    /// </summary>
    public double YValue6 { get; set; }
    /// <summary>
    /// Value for the data series 7
    /// </summary>
    public double YValue7 { get; set; }
    /// <summary>
    /// Value for the data series 8
    /// </summary>
    public double YValue8 { get; set; }
    /// <summary>
    /// Value for the data series 9
    /// </summary>
    public double YValue9 { get; set; }
    /// <summary>
    /// Value for the data series 10
    /// </summary>
    public double YValue10 { get; set; }

    /// <summary>
    /// Are x axis values dates?
    /// </summary>
    public bool IsDate { get; set; }

    /// <summary>
    /// Label to show for the item. May be null. If null, the XValue is used as label.
    /// </summary>
    public string Label  { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_StackedColumn100Chart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle();
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Anlageklassen";
chartStyle.YLabel = "Anteilswert";

var data = new Chart2DData(chartStyle)
{
    FileName = fileName,
    ChartType = ChartType.StackedColumn100Chart,
};

var dt = TestHelper.GetDataTable("StackedColumnChart.xml");
ChartHelper.DataTableToChartItemData(dt, "", data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();
```

# Pie chart

## Sample image

![Sample for pie chart](../../images/PieChart.png)

## Chart data

PieChartItemData class

``` csharp
/// <summary>
/// Item data for a pie chart
/// </summary>
public class PieChartItemData: IChartItemData
{
    /// <summary>
    /// X axis value
    /// </summary>
    public string XValue { get; set; }

    /// <summary>
    /// Value for the series
    /// </summary>
    public double YValue { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_PieChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle(HighResolution);
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.YLabel = "Anteil in %";

var data = new Chart2DData(chartStyle)
{

    FileName = fileName,
    ChartType = ChartType.PieChart,
};

TestDataHelper.PieChartSample(UseDatabase, data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();
```


# Point chart (risk-return-chart in finance)

## Sample image

![Sample for point chart](../../images/PointChart.png)

## Chart data

PointChartItemData class

``` csharp
/// <summary>
/// Point item to show in a point chart
/// </summary>
public class PointChartItemData: IChartItemData
{
    /// <summary>
    /// X axis value
    /// </summary>
    public double XValue { get; set; }

    /// <summary>
    /// Y axis value
    /// </summary>
    public double YValue { get; set; }

    /// <summary>
    /// Label for the data point
    /// </summary>
    public string Label { get; set; }

    /// <summary>
    /// Color index for the data point
    /// </summary>
    public TypoColor Color { get; set; }
}
```

## Code

``` csharp
var fileName = Path.Combine(TestHelper.TestResultPath, $"ScottPlott{FileNameExt}_PointChart.png");

if (File.Exists(fileName)) File.Delete(fileName);

var chartStyle = TestHelper.LoadDefaultChartStyle(HighResolution);
chartStyle.Title = "Test portfolio";
chartStyle.Copyright = "Testfirma";
chartStyle.XLabel = "Risiko in %";
chartStyle.YLabel = "Rendite in %";

var data = new Chart2DData(chartStyle)
{
    FileName = fileName,
    ChartType = ChartType.PointChart,
    XNumberFormat = "0",
    YNumberFormat = "0"
};
TestDataHelper.PointChartSample(UseDatabase, data);

var bitmapServiceFactory = new BitmapServiceFactory();

var x = new Chart2DHandler(data, bitmapServiceFactory);

x.Export();
```

# Stock chart

ToDo

# Using Bodoconsult.Charting in a DI container environment

The central classes for charting in conjunction with a DI container are IChartHandlerFactory for 2D charts and IChart3DHandlerFactory for 3D charts.

``` csharp
// Arrange 
var di = new DiContainer();

// load other providers here if necessary
...

// Act  
var provider = new ChartingDiContainerServiceProvider();
provider.AddServices(di);

// Load more other providers here if necessary
...

// Now build the container
di.BuildServiceProvider();

// Assert
var result = di.Get<IChart3DHandlerFactory>();
Assert.That(result, Is.Not.Null);

// Use DI
var data = new Chart2DData(new Chart2DStyle()); // configuring chartdata as required has to be added here

var ch = result.CreateInstance(data); // Create a chart handler instance now

ch.Export(); // Export the chart to PNG file
```

# Extension methods for charting

For System.Data.DataTables instances there are helpful methods for converting them to chart input data. See the following methods:

-   ToChartItemData()

-   ToPieChartItemData()

-   ToPointChartItemData()

Alternatively you can use the class ChartUtility class.

Column names of the DataTable instances are used as labels for the legend (if applicable).

## ToChartItemData()

ToDo: add description for DataTable

## ToPieChartItemData()

ToDo: add description for DataTable

## ToPointChartItemData()

ToDo: add description for DataTable




# Creating 3D charts

## Use an IChart3DHandler implementation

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

## Implementing IChart3D

One main purpose of implementing IChart3D may be to visualize a math formula. Use method CalculateValues() to implement your math formula there

Antoher purpose of implementing IChart3D may be to visualize real world data in a special  manner. Inject the real world data in your implementation class and process them in the method CalculateValues().

There are the follwoing base classes for IChart3D implementations:

-   BaseSurfaceChart

-   BaseSurfaceWaterfallChart (currently waterfall is not yet implemented)

-   BaseMeshChart

-   BaseMeshWaterfallChart

For your math formulas use DataSeries.XLimitMin, DataSeries.XSpacing and DataSeries.XNumber for datapoint generation on the x-axis and DataSeries.YLimitMin, DataSeries.YSpacing and DataSeries.YNumber.
See SampleSurfaceChart.CalculateValues() for an example


 DataSeries.YLimitMin

### Chart implementation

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


# About us

Bodoconsult <http://www.bodoconsult.de> is a Munich based software company from Germany.

Robert Leisner is senior software developer at Bodoconsult. See his profile on <http://www.bodoconsult.de/Curriculum_vitae_Robert_Leisner.pdf>.

