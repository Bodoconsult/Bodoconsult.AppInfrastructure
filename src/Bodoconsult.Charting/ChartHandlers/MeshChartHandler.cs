// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.ChartBuilders;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.ChartHandlers;

/// <summary>
/// Handles the creation of a 3D mesh chart
/// </summary>
public class MeshChartHandler : BaseChart3DHandler
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public MeshChartHandler(ChartStyle3D chartStyle, IBitmapServiceFactory bitmapServiceFactory) : base(chartStyle, bitmapServiceFactory)
    { }

    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    public override IBitmapService? DrawChart(IBitmapService? canvas)
    {
        // No data points
        if (ChartStyle.PointArray.Length == 0)
        {
            return null;
        }

        ArgumentNullException.ThrowIfNull(canvas);

        ChartStyle.IsHiddenLine = false;
        ChartStyle.IsColormap = false;

        var dsc = new MeshChartBuilder(ChartStyle, canvas)
        {
            Colormap = { ColormapPaintType = ChartStyle.ColormapPaintType }
        };
        dsc.CreateChart();

        return canvas;
    }

    /// <summary>
    /// Get a default chart style for a surface waterfall chart
    /// </summary>
    /// <returns>ChartStyle3D instance</returns>
    public static ChartStyle3D GetDefaultChartStyle3D()
    {
        var chartStyle = new ChartStyle3D
        {
            IsColormap = false,
            IsHiddenLine = false,
        };
        return chartStyle;
    }
}