// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Factories;

/// <summary>
/// Factory for 3D chart handler
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="bitmapServiceFactory">Current bitmap service factory</param>
public class Chart3DHandlerFactory(IBitmapServiceFactory bitmapServiceFactory) : IChart3DHandlerFactory
{
    private readonly IBitmapServiceFactory _bitmapServiceFactory = bitmapServiceFactory;

    /// <summary>
    /// Create an <see cref="IChart3DHandler"/> instance
    /// </summary>
    /// <param name="chartData">Current <see cref="Chart3DStyle"/> instance containing all style properties for the 3D chart</param>
    /// <param name="chartType">The type of the 3D chart to create</param>
    /// <returns><see cref="IChart3DHandler"/> instance for creating the chart</returns>
    public IChart3DHandler CreateInstance(IChart3DData chartData, Chart3DTypeEnum chartType)
    {
        return chartType switch
        {
            Chart3DTypeEnum.SurfaceChart => new SurfaceChartHandler(chartData, _bitmapServiceFactory),
            Chart3DTypeEnum.SurfaceWaterfallChart => new SurfaceWaterfallChartHandler(chartData, _bitmapServiceFactory),
            Chart3DTypeEnum.MeshChart => new MeshChartHandler(chartData, _bitmapServiceFactory),
            Chart3DTypeEnum.MeshWaterfallChart => new MeshWaterfallChartHandler(chartData, _bitmapServiceFactory),
            _ => throw new ArgumentOutOfRangeException(nameof(chartType), chartType, null),
        };
    }
}