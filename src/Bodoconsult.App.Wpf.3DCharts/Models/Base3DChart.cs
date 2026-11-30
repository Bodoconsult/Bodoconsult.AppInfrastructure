// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using System.IO;
using System.Windows.Controls;
using Bodoconsult.App.Abstractions.Helpers;
using Bodoconsult.App.Wpf.Charting.ChartHandlers;
using Bodoconsult.App.Wpf.Charting.Interfaces;
using Bodoconsult.App.Wpf.Charting.Styling;

namespace Bodoconsult.App.Wpf.Charting.Models;

/// <summary>
/// Base class for surface charts
/// </summary>
public abstract class BaseChart : IChart3D
{
    /// <summary>
    /// Default ctor
    /// </summary>
    protected BaseChart()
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
    protected virtual IChartHandler CreateChartHandler()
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
        var ds = ChartStyle.DataSeries;
        ds.XLimitMin = ChartStyle.Xmin;
        ds.YLimitMin = ChartStyle.Ymin;
        ds.XNumber = Convert.ToInt16(Math.Abs((ChartStyle.Xmax - ChartStyle.Xmin) / ds.XSpacing) + 1);
        ds.YNumber = Convert.ToInt16(Math.Abs((ChartStyle.Ymax - ChartStyle.Ymin) / ds.YSpacing) + 1);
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

/// <summary>
/// Base class for surface charts
/// </summary>
public abstract class BaseSurfaceChart : BaseChart
{
    ///// <summary>
    ///// Default ctor
    ///// </summary>
    //protected BaseSurfaceChart()
    //{
    //    System.Windows.Application.Current.Dispatcher.Invoke(() =>
    //    {
    //        ChartStyle = new ChartStyle();
    //    });
    //}

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChartHandler CreateChartHandler()
    {
        return new SurfaceChartHandler(ChartStyle);
    }
}