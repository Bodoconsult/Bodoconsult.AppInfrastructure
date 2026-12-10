// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Charts;

/// <summary>
/// Base class for 3D charts
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="chartData">The chart style to use</param>
/// <param name="bitmapServiceFactory">The factory for creating bitmap services</param>
public abstract class Base3DChart(IChart3DData chartData, IBitmapServiceFactory bitmapServiceFactory) : IChart3D
{
    /// <summary>
    /// The factory for creating bitmap services
    /// </summary>
    protected readonly IBitmapServiceFactory BitmapServiceFactory = bitmapServiceFactory;

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <exception cref="NotSupportedException">Override in derived classes</exception>
    protected virtual IChart3DHandler CreateChartHandler()
    {
        throw new NotSupportedException("Override in derived classes");
    }

    /// <summary>
    /// Keeps the current <see cref="ChartData"/> object for the chart
    /// </summary>
    public IChart3DData ChartData { get; protected set; } = chartData;

    /// <summary>
    /// Load general data needed to draw the chart. 
    /// Overrides must call base.LoadGeneralData(); as last instruction in the overridden method
    /// </summary>
    public virtual void LoadGeneralData()
    {
        // Real world data already loaded?
        if (ChartData.PointArray is { Length: > 0 })
        {
            ChartData.Xmin = Chart3DHelper.XDataMin(ChartData.PointArray);
            ChartData.Xmax = Chart3DHelper.XDataMax(ChartData.PointArray);
            ChartData.Ymin = Chart3DHelper.YDataMin(ChartData.PointArray);
            ChartData.Ymax = Chart3DHelper.YDataMax(ChartData.PointArray);
        }
        else // no real world data
        {
            ChartData.XLimitMin = ChartData.Xmin;
            ChartData.YLimitMin = ChartData.Ymin;
            ChartData.XNumber = Convert.ToInt16(Math.Abs((ChartData.Xmax - ChartData.Xmin) / ChartData.XSpacing) + 1);
            ChartData.YNumber = Convert.ToInt16(Math.Abs((ChartData.Ymax - ChartData.Ymin) / ChartData.YSpacing) + 1);
        }
    }

    /// <summary>
    /// Calculate the z-axis values for the 3D chart. May be overwritten for implementing own formulas or loading real world data
    /// </summary>
    public virtual void CalculateValues()
    {
        throw new NotSupportedException("Override in derived classes");
    }

    /// <summary>
    /// Export the chart as PNG file
    /// </summary>
    /// <param name="path"></param>
    public virtual void ExportChartAsPng(string path)
    {
        var chart = CreateChartHandler();
        chart.DrawChartToPng(path);
    }

    /// <summary>
    /// Export the chart as PNG file
    /// </summary>
    public virtual MemoryStream? ExportChartAsStream()
    {
        var chart = CreateChartHandler();
        return chart?.DrawChartToStream();
    }

    /// <summary>
    /// Draw chart in a canvas
    /// </summary>
    /// <returns></returns>
    public IBitmapService? ExportAsCanvas()
    {
        var chart = CreateChartHandler();
        return chart.DrawChart();
    }
}