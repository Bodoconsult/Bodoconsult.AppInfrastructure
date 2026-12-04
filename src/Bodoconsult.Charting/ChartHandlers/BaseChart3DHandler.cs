// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Services;

namespace Bodoconsult.Charting.ChartHandlers;

/// <summary>
/// Handles the creation of a 3D surface chart
/// </summary>
public abstract class BaseChart3DHandler : IChart3DHandler
{

    private IBitmapServiceFactory _bitmapServiceFactory;

    /// <summary>
    /// Default ctor
    /// </summary>
    protected BaseChart3DHandler(ChartStyle3D chartStyle, IBitmapServiceFactory bitmapServiceFactory)
    {
        ChartStyle = chartStyle;
        _bitmapServiceFactory = bitmapServiceFactory;
    }

    /// <summary>
    /// Styling information and series data for the surface chart
    /// </summary>
    public ChartStyle3D ChartStyle { get; }

    /// <summary>
    /// Draws the chart in a new canvas
    /// </summary>
    /// <returns>Canvas with the drawn chart or null</returns>
    public IBitmapService? DrawChart()
    {
        var canvas = _bitmapServiceFactory.CreateInstance();
        ArgumentNullException.ThrowIfNull(canvas);
        return DrawChart(canvas);
    }

    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    public virtual IBitmapService? DrawChart(IBitmapService canvas)
    {
        throw new NotSupportedException("Override method in derived classes");
    }

    /// <summary>
    /// Draw chart to PNG file
    /// </summary>
    /// <param name="path">File path</param>
    public void DrawChartToPng(string path)
    {
        ArgumentException.ThrowIfNullOrEmpty(path);

        var stream = DrawChartToStream();

        if (stream is null)
        {
            return;
        }

        if (File.Exists(path))
        {
            File.Delete(path);
        }

        using (var fstream = File.OpenWrite(path))
        {
            stream.WriteTo(fstream);
            fstream.Flush();
            fstream.Close();
        }
    }

    /// <summary>
    /// Draw chart to a MemoryStream
    /// </summary>
    /// <returns>Memory stream or null</returns>
    public MemoryStream? DrawChartToStream()
    {
        var canvas = DrawChart();
        return canvas?.SaveAsMemoryStream();
    }
}