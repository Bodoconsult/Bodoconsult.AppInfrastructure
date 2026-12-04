// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Charting.Interfaces;

/// <summary>
/// Public factory for <see cref="IChart3DHandler"/> instances
/// </summary>
public interface IChartHandler3DFactory
{
    /// <summary>
    /// Create an <see cref="IChart3DHandler"/> instance
    /// </summary>
    /// <param name="chartStyle">Current <see cref="ChartStyle3D"/> instance containing all style properties for the 3D chart</param>
    /// <param name="chartType">The type of the 3D chart to create</param>
    /// <returns><see cref="IChart3DHandler"/> instance for creating the chart</returns>
    IChart3DHandler CreateInstance(ChartStyle3D chartStyle, Chart3TypeEnum chartType);
}