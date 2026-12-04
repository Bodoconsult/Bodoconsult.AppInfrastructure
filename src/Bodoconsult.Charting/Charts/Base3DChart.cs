// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting;

/// <summary>
/// Base class for 3D charts
/// </summary>
public abstract class Base3DChart : IChart3D
{
    /// <summary>
    /// The factory for creating bitmap services
    /// </summary>
    protected readonly IBitmapServiceFactory BitmapServiceFactory;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="chartStyle">The chart style to use</param>
    /// <param name="bitmapServiceFactory">The factory for creating bitmap services</param>
    protected Base3DChart(ChartStyle3D chartStyle, IBitmapServiceFactory bitmapServiceFactory)
    {
        ChartStyle = chartStyle;
        BitmapServiceFactory = bitmapServiceFactory;
    }

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <exception cref="NotSupportedException">Override in derived classes</exception>
    protected virtual IChart3DHandler CreateChartHandler()
    {
        throw new NotSupportedException("Override in derived classes");
    }

    /// <summary>
    /// Keeps the current <see cref="ChartStyle"/> object for the chart
    /// </summary>
    public ChartStyle3D ChartStyle { get; protected set; }

    /// <summary>
    /// Load general data needed to draw the chart. 
    /// Overrides must call base.LoadGeneralData(); as last instruction in the overridden method
    /// </summary>
    public virtual void LoadGeneralData()
    {
        // Real world data already loaded?
        if (ChartStyle.PointArray is { Length: > 0 })
        {
            ChartStyle.Xmin = Chart3DHelper.XDataMin(ChartStyle.PointArray);
            ChartStyle.Xmax = Chart3DHelper.XDataMax(ChartStyle.PointArray);
            ChartStyle.Ymin = Chart3DHelper.YDataMin(ChartStyle.PointArray);
            ChartStyle.Ymax = Chart3DHelper.YDataMax(ChartStyle.PointArray);
        }
        else // no real world data
        {
            ChartStyle.XLimitMin = ChartStyle.Xmin;
            ChartStyle.YLimitMin = ChartStyle.Ymin;
            ChartStyle.XNumber = Convert.ToInt16(Math.Abs((ChartStyle.Xmax - ChartStyle.Xmin) / ChartStyle.XSpacing) + 1);
            ChartStyle.YNumber = Convert.ToInt16(Math.Abs((ChartStyle.Ymax - ChartStyle.Ymin) / ChartStyle.YSpacing) + 1);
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