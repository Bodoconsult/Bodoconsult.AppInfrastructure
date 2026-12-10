// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartHandlers;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Factories;

/// <summary>
/// Public factory for <see cref="Chart2DHandler"/> instances
/// </summary>
public class Chart2DHandlerFactory: IChart2DHandlerFactory
{
    private readonly IBitmapServiceFactory _bitmapServiceFactory;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Current <see cref="IBitmapServiceFactory"/> instance</param>
    public Chart2DHandlerFactory(IBitmapServiceFactory bitmapServiceFactory)
    {
        _bitmapServiceFactory = bitmapServiceFactory;
    }

    /// <summary>
    /// Create an <see cref="Chart2DHandler"/> instance
    /// </summary>
    /// <param name="chartData">Current <see cref="IChart2DData"/> instance containing all data to use in the chart</param>
    /// <returns><see cref="IChart2DHandler"/> instance for creating the chart</returns>
    public IChart2DHandler CreateInstance(IChart2DData chartData)
    {
        return new Chart2DHandler(chartData, _bitmapServiceFactory);
    }
}