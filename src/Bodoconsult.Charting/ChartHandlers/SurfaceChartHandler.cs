// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.Charting.ChartBuilders;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.ChartHandlers;

/// <summary>
/// Handles the creation of a 3D surface chart
/// </summary>
public class SurfaceChartHandler : BaseChart3DHandler
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public SurfaceChartHandler(ChartStyle3D chartStyle) : base(chartStyle)
    { }

    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    public override IBitmapService? DrawChart(IBitmapService canvas)
    {
        // No data points
        if (ChartStyle.PointArray.Length == 0)
        {
            return null;
        }
        
        ChartStyle.IsHiddenLine = true;

        var dsc = new SurfaceChartBuilder(ChartStyle, canvas)
        {
            Colormap = { ColormapPaintType = ColormapPaint.ColormapPaintEnum.Jet }
        };
        dsc.CreateChart();

        return canvas;
    }
}