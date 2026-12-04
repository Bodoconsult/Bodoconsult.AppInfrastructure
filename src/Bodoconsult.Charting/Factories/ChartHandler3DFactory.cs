// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Factories;

/// <summary>
/// Factory for 3D chart handler
/// </summary>
public class ChartHandler3DFactory : IChartHandler3DFactory
{
    private readonly IBitmapServiceFactory _bitmapServiceFactory;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Current bitmap service factory</param>
    public ChartHandler3DFactory(IBitmapServiceFactory bitmapServiceFactory)
    {
        _bitmapServiceFactory = bitmapServiceFactory;
    }

    /// <summary>
    /// Create an <see cref="IChart3DHandler"/> instance
    /// </summary>
    /// <param name="chartStyle">Current <see cref="ChartStyle3D"/> instance containing all style properties for the 3D chart</param>
    /// <param name="chartType">The type of the 3D chart to create</param>
    /// <returns><see cref="IChart3DHandler"/> instance for creating the chart</returns>
    public IChart3DHandler CreateInstance(ChartStyle3D chartStyle, Chart3TypeEnum chartType)
    {
        switch (chartType)
        {
            case Chart3TypeEnum.SurfaceChart:
                return new SurfaceChartHandler(chartStyle, _bitmapServiceFactory);
            case Chart3TypeEnum.SurfaceWaterfallChart:
                return new SurfaceWaterfallChartHandler(chartStyle, _bitmapServiceFactory);
            case Chart3TypeEnum.MeshChart:
                return new MeshChartHandler(chartStyle, _bitmapServiceFactory);
            case Chart3TypeEnum.MeshWaterfallChart:
                return new MeshWaterfallChartHandler(chartStyle, _bitmapServiceFactory);
            default:
                throw new ArgumentOutOfRangeException(nameof(chartType), chartType, null);
        }
    }
}