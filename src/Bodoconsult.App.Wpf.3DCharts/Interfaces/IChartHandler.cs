// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;
using System.Windows.Controls;
using Bodoconsult.App.Wpf.Charting.Models;
using Bodoconsult.App.Wpf.Charting.Styling;

namespace Bodoconsult.App.Wpf.Charting.Interfaces;

/// <summary>
/// Interface for chart handlers calling internally the real chart builder instances
/// </summary>
public interface IChartHandler
{
    /// <summary>
    /// Styling information and series data for the surface chart
    /// </summary>
    ChartStyle3D ChartStyle { get; }

    /// <summary>
    /// Draws the chart in a new canvas
    /// </summary>
    /// <returns>Canvas with the drawn chart or null</returns>
    Canvas? DrawChart();

    /// <summary>
    /// Draws a chart in an existing canvas
    /// </summary>
    /// <param name="canvas">Canvas to draw the chart on</param>
    /// <returns>Canvas with the drawn chart or null</returns>
    Canvas? DrawChart(Canvas canvas);

    /// <summary>
    /// Draw chart to PNG file
    /// </summary>
    /// <param name="path">File path</param>
    void DrawChartToPng(string path);

    /// <summary>
    /// Draw chart to a MemoryStream
    /// </summary>
    /// <returns></returns>
    MemoryStream? DrawChartToStream();

    /// <summary>
    /// Save 3D-Chart as XAML file
    /// </summary>
    /// <param name="path">File path</param>
    void DrawChartToXamlFile(string path);
}