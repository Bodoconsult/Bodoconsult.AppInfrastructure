// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Interface for all data needed for a 3D chart to be created
/// </summary>
public interface IChart3DData : IChartData, IChart3DStyle
{
    /// <summary>
    /// Data points for chart surface
    /// </summary>
    TypoPoint3D[,] PointArray { get; set; }
}