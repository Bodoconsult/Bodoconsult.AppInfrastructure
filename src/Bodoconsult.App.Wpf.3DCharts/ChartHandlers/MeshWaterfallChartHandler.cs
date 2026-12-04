// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Windows.Controls;
using Bodoconsult.App.Wpf.Charting.ChartBuilders;
using Bodoconsult.App.Wpf.Charting.Interfaces;

namespace Bodoconsult.App.Wpf.Charting.ChartHandlers;

/// <summary>
/// Handles the creation of a 3D mesh chart with waterfall effect
/// </summary>
public class MeshWaterfallChartHandler : BaseChart3DHandler
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public MeshWaterfallChartHandler(ChartStyle3D chartStyle) : base(chartStyle)
    { }

    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    public override Canvas? DrawChart(Canvas canvas)
    {
        // No data points
        if (ChartStyle.PointArray.Length == 0)
        {
            return null;
        }



        System.Windows.Application.Current.Dispatcher.Invoke(() =>
        {
            ChartStyle.IsHiddenLine = false;
            ChartStyle.IsColormap = false;

            var dsc = new MeshWaterfallChartBuilder(ChartStyle, canvas)
            {
                Colormap = { ColormapBrushType = ColormapBrush.ColormapBrushEnum.Jet }
            };
            dsc.CreateChart();
        });

        return canvas;
    }
}