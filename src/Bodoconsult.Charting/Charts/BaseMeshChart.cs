// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting;

/// <summary>
/// Base class for mesh charts
/// </summary>
public abstract class BaseMeshChart : Base3DChart
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Current bitmap service factory</param>
    protected BaseMeshChart(IBitmapServiceFactory bitmapServiceFactory) : base(MeshChartHandler.GetDefaultChartStyle3D(), bitmapServiceFactory)
    { }

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChart3DHandler CreateChartHandler()
    {
        return new MeshChartHandler(ChartStyle, BitmapServiceFactory);
    }
}