// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;
using System.Windows.Controls;
using Bodoconsult.App.Wpf.Charting.Styling;
using Bodoconsult.App.Wpf.Charting.Charts;

namespace Bodoconsult.App.Wpf.Charting.Interfaces;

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
    /// <param name="width">width in pixels</param>
    /// <param name="height">height in pixels</param>
    void ExportChartAsPng(string path, int width=1024, int height=768);

    /// <summary>
    /// Export the chart as PNG file
    /// </summary>
    /// <param name="width">width in pixels</param>
    /// <param name="height">height in pixels</param>
    MemoryStream? ExportChartAsStream(int width=1024, int height=768);

    /// <summary>
    /// Draw chart in a canvas
    /// </summary>
    /// <returns></returns>
    Canvas? ExportAsCanvas(int width=1024, int height=768);

    /// <summary>
    /// Draw surface chart directly into a canvas to show in WPF UI
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart in</param>
    void DrawToCanvas(Canvas canvas);
}