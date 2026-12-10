// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Public factory for <see cref="IChart3DHandler"/> instances
/// </summary>
public interface IChart3DHandlerFactory
{
    /// <summary>
    /// Create an <see cref="IChart3DHandler"/> instance
    /// </summary>
    /// <param name="chartData">Current 3D chart data</param>
    /// <param name="chartType">The type of the 3D chart to create</param>
    /// <returns><see cref="IChart3DHandler"/> instance for creating the chart</returns>
    IChart3DHandler CreateInstance(IChart3DData chartData, Chart3DTypeEnum chartType);
}