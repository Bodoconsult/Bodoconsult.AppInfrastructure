// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Public factory for <see cref="IChart2DHandler"/> instances
/// </summary>
public interface IChart2DHandlerFactory
{
    /// <summary>
    /// Create an <see cref="IChart2DHandler"/> instance
    /// </summary>
    /// <param name="chartData">Current <see cref="IChart2DData"/> instance containing all data to use in the chart</param>
    /// <returns><see cref="IChart2DHandler"/> instance for creating the chart</returns>
    IChart2DHandler CreateInstance(IChart2DData chartData);
}