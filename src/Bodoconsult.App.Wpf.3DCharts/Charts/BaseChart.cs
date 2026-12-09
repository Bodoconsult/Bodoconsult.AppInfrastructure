// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;
using System.Windows.Controls;
using Bodoconsult.App.Wpf.Charting.Helpers;
using Bodoconsult.App.Abstractions.Helpers;
using Bodoconsult.App.Wpf.Charting.Interfaces;

namespace Bodoconsult.App.Wpf.Charting.Charts;

/// <summary>
/// Base class for surface charts
/// </summary>
public abstract class BaseChart : IChart3D
{
    /// <summary>
    /// Default ctor
    /// </summary>
#pragma warning disable CS8618 // Non-nullable field must contain a non-null value when exiting constructor. Consider adding the 'required' modifier or declaring as nullable.
    protected BaseChart()
#pragma warning restore CS8618 // Non-nullable field must contain a non-null value when exiting constructor. Consider adding the 'required' modifier or declaring as nullable.
    {
        System.Windows.Application.Current.Dispatcher.Invoke(() =>
        {
            ChartStyle = new ChartStyle3D();
        });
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
    /// <param name="width">width in pixels</param>
    /// <param name="height">height in pixels</param>
    public virtual void ExportChartAsPng(string path, int width = 1024, int height = 768)
    {
        ChartStyle.Width = width;
        ChartStyle.Height = height;

        var chart = CreateChartHandler();
        chart.DrawChartToPng(path);
    }

    /// <summary>
    /// Export the chart as PNG file
    /// </summary>
    /// <param name="width">width in pixels</param>
    /// <param name="height">height in pixels</param>
    public virtual MemoryStream? ExportChartAsStream(int width = 1024, int height = 768)
    {
        ChartStyle.Width = width;
        ChartStyle.Height = height;

        var chart = CreateChartHandler();
        return chart.DrawChartToStream();
    }

    /// <summary>
    /// Draw chart in a canvas
    /// </summary>
    /// <returns></returns>
    public Canvas? ExportAsCanvas(int width = 1024, int height = 768)
    {
        ChartStyle.Width = width;
        ChartStyle.Height = height;

        var chart = CreateChartHandler();
        return chart.DrawChart();
    }

    /// <summary>
    /// Draw surface chart directly into a canvas to show in WPF UI
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart in</param>
    public void DrawToCanvas(Canvas canvas)
    {
        ChartStyle.Width = MeasurementHelper.GetPxFromDiu(canvas.ActualWidth);
        ChartStyle.Height = MeasurementHelper.GetPxFromDiu(canvas.ActualHeight);

        var chart = CreateChartHandler();
        chart.DrawChart(canvas);
    }
}