// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting;

/// <summary>
/// Base class for mesh Waterfall charts
/// </summary>
public abstract class BaseMeshWaterfallChart : Base3DChart
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Current bitmap service factory</param>
    protected BaseMeshWaterfallChart(IBitmapServiceFactory bitmapServiceFactory) : base(MeshWaterfallChartHandler.GetDefaultChartStyle3D(), bitmapServiceFactory)
    { }

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChart3DHandler CreateChartHandler()
    {
        return new MeshWaterfallChartHandler(ChartStyle, BitmapServiceFactory);
    }
}