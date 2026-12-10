// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Charts;

/// <summary>
/// Base class for surface waterfall charts
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="bitmapServiceFactory">Current bitmap service factory</param>
public abstract class BaseSurfaceWaterfallChart(IBitmapServiceFactory bitmapServiceFactory) : Base3DChart(SurfaceWaterfallChartHandler.GetDefaultChart3DData(), bitmapServiceFactory)
{
    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChart3DHandler CreateChartHandler()
    {
        return new SurfaceWaterfallChartHandler(ChartData, BitmapServiceFactory);
    }
}