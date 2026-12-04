// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Charts;

/// <summary>
/// Base class for surface waterfall charts
/// </summary>
public abstract class BaseSurfaceWaterfallChart : Base3DChart
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Current bitmap service factory</param>
    protected BaseSurfaceWaterfallChart(IBitmapServiceFactory bitmapServiceFactory) : base(SurfaceWaterfallChartHandler.GetDefaultChartStyle3D(), bitmapServiceFactory)
    { }

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChart3DHandler CreateChartHandler()
    {
        return new SurfaceWaterfallChartHandler(ChartStyle, BitmapServiceFactory);
    }
}