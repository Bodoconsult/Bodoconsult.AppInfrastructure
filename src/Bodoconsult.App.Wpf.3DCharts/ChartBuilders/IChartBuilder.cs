// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Windows;
using System.Windows.Controls;
using Bodoconsult.App.Wpf.Charting.Styling;

namespace Bodoconsult.App.Wpf.Charting.ChartBuilders;

public interface IChartBuilder
{
    /// <summary>
    /// Brush used for color map
    /// </summary>
    ColormapBrush Colormap { get; set; }

    /// <summary>
    /// Show color map: true/false
    /// </summary>
    bool IsColormap { get; set; }

    /// <summary>
    /// Line hidden?
    /// </summary>
    bool IsHiddenLine { get; set; }

    /// <summary>
    /// The current canvas to draw in
    /// </summary>
    Canvas ChartCanvas { get; }

    /// <summary>
    /// Create the surface chart
    /// </summary>
    void CreateChart();

    /// <summary>
    /// Adds the core elements to the chart
    /// </summary>
    void AddChartCore();

    /// <summary>
    /// Create a color bar for the chart
    /// </summary>
    /// <param name="zmin">Minimum z value</param>
    /// <param name="zmax">Maximum z value</param>
    void AddColorBar(double zmin, double zmax);

    /// <summary>
    /// Add a tick line to the axis
    /// </summary>
    /// <param name="pt1"></param>
    /// <param name="pt2"></param>
    void AddTickLine(Point pt1, Point pt2);
}