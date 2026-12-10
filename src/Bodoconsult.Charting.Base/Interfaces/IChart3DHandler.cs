// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Interface for chart handlers calling internally the real 3D chart builder instances
/// </summary>
public interface IChart3DHandler
{
    /// <summary>
    /// Chart data and styling info for the surface chart
    /// </summary>
    IChart3DData ChartData { get; }

    /// <summary>
    /// Draws the chart in a new canvas
    /// </summary>
    /// <returns>Canvas with the drawn chart or null</returns>
    IBitmapService? DrawChart();

    /// <summary>
    /// Draw chart to PNG file
    /// </summary>
    /// <param name="path">File path</param>
    void DrawChartToPng(string path);

    /// <summary>
    /// Draw chart to a MemoryStream
    /// </summary>
    /// <returns>Memory stream or null</returns>
    MemoryStream? DrawChartToStream();
}