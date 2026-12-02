// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Wpf.Charting.ChartHandlers;
using Bodoconsult.App.Wpf.Charting.Interfaces;

namespace Bodoconsult.App.Wpf.Charting.Charts;

/// <summary>
/// Base class for surface waterfall charts
/// </summary>
public abstract class BaseSurfaceWaterfallChart : BaseChart
{
    ///// <summary>
    ///// Default ctor
    ///// </summary>
    //protected BaseSurfaceChart()
    //{
    //    System.Windows.Application.Current.Dispatcher.Invoke(() =>
    //    {
    //        ChartStyle = new ChartStyle();
    //    });
    //}

    /// <summary>
    /// Create the chart handler
    /// </summary>
    /// <returns>Chart handler instance</returns>
    protected override IChart3DHandler CreateChartHandler()
    {
        return new SurfaceWaterfallChartHandler(ChartStyle);
    }
}