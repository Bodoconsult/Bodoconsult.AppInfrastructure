// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartBuilders;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.ChartHandlers;

/// <summary>
/// Handles the creation of a 3D mesh chart with waterfall effect
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
public class MeshWaterfallChartHandler(IChart3DData chartData, IBitmapServiceFactory bitmapServiceFactory) : BaseChart3DHandler(chartData, bitmapServiceFactory)
{
    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    public override IBitmapService? DrawChart(IBitmapService? canvas)
    {
        // No data points
        if (ChartData.PointArray.Length == 0)
        {
            return null;
        }

        ArgumentNullException.ThrowIfNull(canvas);

        ChartData.IsHiddenLine = false;
        ChartData.IsColormap = false;

        var dsc = new MeshWaterfallChartBuilder(ChartData, canvas)
        {
            Colormap = { ColormapPaintType = ChartData.ColormapPaintType }
        };
        dsc.CreateChart();

        return canvas;
    }

    /// <summary>
    /// Get a default chart data for a surface waterfall chart
    /// </summary>
    /// <returns>Chart3DData instance</returns>
    public static IChart3DData GetDefaultChart3DData()
    {
        var chartStyle = new Chart3DStyle
        {
            IsColormap = false,
            IsHiddenLine = false,
        };
        return new Chart3DData(chartStyle);
    }
}