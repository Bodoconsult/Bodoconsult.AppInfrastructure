// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Windows.Controls;
using Bodoconsult.App.Wpf.Charting.ChartBuilders;
using Bodoconsult.App.Wpf.Charting.Models;
using Bodoconsult.App.Wpf.Charting.Styling;

namespace Bodoconsult.App.Wpf.Charting.ChartHandlers;

/// <summary>
/// Handles the creation of a 3D surface chart with waterfall effect
/// </summary>
public class SurfaceWaterfallChartHandler : BaseChartHandler
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public SurfaceWaterfallChartHandler(ChartStyle3D chartStyle) : base(chartStyle)
    { }

    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    public override Canvas? DrawChart(Canvas canvas)
    {
        // No data points
        if (ChartStyle.DataSeries.PointArray.Length == 0)
        {
            return null;
        }

        System.Windows.Application.Current.Dispatcher.Invoke(() =>
        {
            var dsc = new SurfaceWaterfallChartBuilder(ChartStyle, canvas)
            {
                IsColormap = false,
                IsHiddenLine = true,
                Colormap = { ColormapBrushType = ColormapBrush.ColormapBrushEnum.Jet }
            };
            dsc.CreateChart();
        });

        return canvas;
    }
}