// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting;

/// <summary>
/// Base class for surface charts
/// </summary>
public abstract class BaseSurfaceChart : Base3DChart
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Current bitmap service factory</param>
    protected BaseSurfaceChart(IBitmapServiceFactory bitmapServiceFactory) : base(SurfaceChartHandler.GetDefaultChartStyle3D(), bitmapServiceFactory)
    { }

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChart3DHandler CreateChartHandler()
    {
        return new SurfaceChartHandler(ChartStyle, BitmapServiceFactory);
    }
}