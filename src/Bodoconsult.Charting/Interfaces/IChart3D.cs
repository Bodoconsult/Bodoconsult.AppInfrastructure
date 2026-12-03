// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Interfaces;

/// <summary>
/// Interface for 3D chart generation. Use <see cref="BaseChart"/> for implementations if possible
/// </summary>
public interface IChart3D
{
    /// <summary>
    /// Keeps the current <see cref="ChartStyle"/> object for the chart
    /// </summary>
    ChartStyle3D ChartStyle { get; }

    /// <summary>
    /// Load general data needed to draw the chart. 
    /// Overrides must call base.LoadGeneralData(); as last instruction in the overridden method
    /// </summary>
    void LoadGeneralData();

    /// <summary>
    /// Calculate the z-axis values for the 3D chart. May be overwritten for implementing own formulas or loading real world data
    /// </summary>
    void CalculateValues();

    /// <summary>
    /// Export the chart as PNG file
    /// </summary>
    /// <param name="path"></param>
    void ExportChartAsPng(string path);

    /// <summary>
    /// Export the chart as PNG file
    /// </summary>
    MemoryStream ExportChartAsStream();

    /// <summary>
    /// Draw chart in a canvas
    /// </summary>
    /// <returns></returns>
    IBitmapService ExportAsCanvas();

    /// <summary>
    /// Draw surface chart directly into a canvas to show in WPF UI
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart in</param>
    void DrawToCanvas(IBitmapService canvas);
}