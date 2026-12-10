// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.App.Abstractions.Interfaces;

/// <summary>
/// Interface for styles for 3D charts
/// </summary>
public interface IChart3DStyle : IChartStyle
{
    /// <summary>
    /// Mesh line color to use for series
    /// </summary>
    TypoColor MeshLineColor { get; set; }

    /// <summary>
    /// Mesh line width for series
    /// </summary>
    double MeshLineWidth { get; set; }

    /// <summary>
    /// Mesh line pattern to use for series
    /// </summary>
    TypoLinePatternEnum MeshLinePattern { get; set; }

    /// <summary>
    /// Numberformat to use for z-axis labels only: default is value of <see cref="Chart2DStyle.XNumberFormat"/>
    /// </summary>
    string ZNumberFormat { get; set; }

    /// <summary>
    /// Z axis grid visible
    /// </summary>
    bool IsZGrid { get; set; }

    /// <summary>
    /// Z axis label
    /// </summary>
    string ZLabel { get; set; }

    /// <summary>
    /// Elevation used for the chart
    /// </summary>
    double Elevation { get; set; }

    /// <summary>
    /// Azimuth used for the chart
    /// </summary>
    double Azimuth { get; set; }

    /// <summary>
    /// Max value for z axis
    /// </summary>
    double Zmax { get; set; }

    /// <summary>
    /// Min value for z axis
    /// </summary>
    double Zmin { get; set; }

    /// <summary>
    /// Distance from one tick to the next for x-axis
    /// </summary>
    double XTickDistance { get; set; }

    /// <summary>
    /// Distance from one tick to the next for y-axis
    /// </summary>
    double YTickDistance { get; set; }

    /// <summary>
    /// Distance from one tick to the next for z-axis
    /// </summary>
    double ZTickDistance { get; set; }

    /// <summary>
    /// Use interpolation for chart drawing if available. If false then the chart is drawn with the original values only. Default is false
    /// </summary>
    bool UseInterpolation { get; set; }

    /// <summary>
    /// Number of interpolation steps between to values. Default 5
    /// </summary>
    int NumberOfInterpolations { get; set; }

    /// <summary>
    /// Show color map: true/false. Default: false
    /// </summary>
    bool IsColormap { get; set; }

    /// <summary>
    /// Line hidden?
    /// </summary>
    bool IsHiddenLine { get; set; }

    /// <summary>
    /// Type of colormap paint. Defaults to ColormapPaintEnum.Jet
    /// </summary>
    ColormapPaintEnum ColormapPaintType { get; set; }

    /// <summary>
    /// Lower limit value for x-axis datapoint generation (used in math formulas)
    /// </summary>
    double XLimitMin { get; set; }

    /// <summary>
    /// Lower limit value for y-axis datapoint generation (used in math formulas)
    /// </summary>
    double YLimitMin { get; set; }

    /// <summary>
    /// Spacing of the x-axis datapoint generation(used in math formulas)
    /// </summary>
    double XSpacing { get; set; }

    /// <summary>
    /// Spacing of the y-axis datapoint generation (used in math formulas)
    /// </summary>
    double YSpacing { get; set; }

    /// <summary>
    /// Number of datapoints on the x-axis (used in math formulas)
    /// </summary>
    int XNumber { get; set; }

    /// <summary>
    /// Number of datapoints on the y-axis (used in math formulas)
    /// </summary>
    int YNumber { get; set; }
}