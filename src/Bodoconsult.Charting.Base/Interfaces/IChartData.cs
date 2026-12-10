// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Base interface for all data needed for a chart to be created
/// </summary>
public interface IChartData
{
    /// <summary>
    /// File name the chart has to be saved to
    /// </summary>
    string? FileName { get; set; }
}