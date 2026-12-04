// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Interfaces;

/// <summary>
/// Chartstyle enhancements for 3D charts like surface and mesh charts
/// </summary>
public class ChartStyle3D: ChartStyle
{
    #region Ctor

    /// <summary>
    /// default ctor
    /// </summary>
    public ChartStyle3D()
    {
        Ymin = -3;
        Ymax = 3;
        Xmin = -5;
        Xmax = 5;

        IsYGrid = true;
        IsXGrid = true;

        //Width = 1024;
        //Height = 768;
    }

    #endregion

    #region Public properties  

    /// <summary>
    /// Data points for chart surface
    /// </summary>
    public Point3D[,] PointArray { get; set; } = new Point3D[0, 0];


    #region Chart formatting

    /// <summary>
    /// Mesh line color to use for series
    /// </summary>
    public TypoColor MeshLineColor { get; set; } = TypoColors.DarkGray;

    /// <summary>
    /// Mesh line width for series
    /// </summary>
    public double MeshLineWidth { get; set; } = 0.5;

    /// <summary>
    /// Mesh line pattern to use for series
    /// </summary>
    public TypoLinePatternEnum MeshLinePattern { get; set; } = TypoLinePatternEnum.Solid;

    /// <summary>
    /// Numberformat to use for z-axis labels only: default is value of <see cref="ChartStyle.XNumberFormat"/>
    /// </summary>
    public string ZNumberFormat { get; set; } = "#,##0.00";

    /// <summary>
    /// Z axis grid visible
    /// </summary>
    public bool IsZGrid { get; set; } = true;

    /// <summary>
    /// Z axis label
    /// </summary>
    public string ZLabel { get; set; } = "Z Axis";

    /// <summary>
    /// Elevation used for the chart
    /// </summary>
    public double Elevation { get; set; } = 30;

    /// <summary>
    /// Azimuth used for the chart
    /// </summary>
    public double Azimuth { get; set; } = -37.5;

    /// <summary>
    /// Max value for z axis
    /// </summary>
    public double Zmax { get; set; } = 6;

    /// <summary>
    /// Min value for z axis
    /// </summary>
    public double Zmin { get; set; } = -6;

    /// <summary>
    /// Distance from one tick to the next for x-axis
    /// </summary>
    public double XTickDistance { get; set; } = 1;

    /// <summary>
    /// Distance from one tick to the next for y-axis
    /// </summary>
    public double YTickDistance { get; set; } = 1;

    /// <summary>
    /// Distance from one tick to the next for z-axis
    /// </summary>
    public double ZTickDistance { get; set; } = 3;

    /// <summary>
    /// Use interpolation for chart drawing if available. If false then the chart is drawn with the original values only. Default is false
    /// </summary>
    public bool UseInterpolation { get; set; }

    /// <summary>
    /// Number of interpolation steps between to values. Default 5
    /// </summary>
    public int NumberOfInterpolations { get; set; } = 5;

    /// <summary>
    /// Show color map: true/false. Default: false
    /// </summary>
    public bool IsColormap { get; set; } = false;

    /// <summary>
    /// Line hidden?
    /// </summary>
    public bool IsHiddenLine { get; set; }

    /// <summary>
    /// Type of colormap paint. Defaults to ColormapPaintEnum.Jet
    /// </summary>
    public ColormapPaintEnum ColormapPaintType { get; set; } = ColormapPaintEnum.Jet;

    #endregion

    #region Math formulas

    /// <summary>
    /// Lower limit value for x-axis datapoint generation (used in math formulas)
    /// </summary>
    public double XLimitMin { get; set; } = -5;

    /// <summary>
    /// Lower limit value for y-axis datapoint generation (used in math formulas)
    /// </summary>
    public double YLimitMin { get; set; } = 5;

    /// <summary>
    /// Spacing of the x-axis datapoint generation(used in math formulas)
    /// </summary>
    public double XSpacing { get; set; } = 1;

    /// <summary>
    /// Spacing of the y-axis datapoint generation (used in math formulas)
    /// </summary>
    public double YSpacing { get; set; } = 1;

    /// <summary>
    /// Number of datapoints on the x-axis (used in math formulas)
    /// </summary>
    public int XNumber { get; set; } = 10;

    /// <summary>
    /// Number of datapoints on the y-axis (used in math formulas)
    /// </summary>
    public int YNumber { get; set; } = 10;

    #endregion




    #endregion
}