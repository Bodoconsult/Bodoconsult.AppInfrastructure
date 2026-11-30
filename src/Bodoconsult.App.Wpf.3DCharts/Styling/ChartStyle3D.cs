// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Wpf.Charting.Models;

namespace Bodoconsult.App.Wpf.Charting.Styling;

/// <summary>
/// Chartstyle enhancements for 3D charts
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

        //var brush = new LinearGradientBrush
        //{
        //    StartPoint = new Point(0, 0),
        //    EndPoint = new Point(0, 1)
        //};

        //brush.GradientStops.Add(new GradientStop(Color.FromRgb(208, 223, 255), 0.0));
        //brush.GradientStops.Add(new GradientStop(Colors.White, 1.0));


        //Background = brush;
        //Copyright = "Bodoconsult GmbH";
        //ChartBorderColor = TypoColor.FromArgb(208, 223, 255);
        //ChartBorderWidth = 2;
        Width = 1024;
        Height = 768;
        //ChartShadow = 0.0175;
        //ChartShadowColor = TypoColors.DimGray;
    }

    #endregion

    #region Public properties  

    /// <summary>
    /// Data series to print in the surface chart
    /// </summary>
    public DataSeries DataSeries { get; set; } = new();

    /// <summary>
    /// Numberformat to use for z-axis labels only: default is value of <see cref="ChartStyle.XAxisNumberformat"/>
    /// </summary>
    public string ZAxisNumberformat { get; set; } = "#,##0.00";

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
    /// Tick for x-axis
    /// </summary>
    public double XTick { get; set; } = 1;

    /// <summary>
    /// Tick for y-axis
    /// </summary>
    public double YTick { get; set; } = 1;

    /// <summary>
    /// Tick for z-axis
    /// </summary>
    public double ZTick { get; set; } = 3;

    /// <summary>
    /// Use interpolation for chart drawing if available. If false then the chart is drawn with the original values only. Default is false
    /// </summary>
    public bool UseInterpolation { get; set; }

    /// <summary>
    /// Number of interpolation steps between to values. Default 2
    /// </summary>
    public int NumberOfInterpolations { get; set; } = 2;

    /// <summary>
    /// Show color map: true/false. Default: false
    /// </summary>
    public bool IsColormap { get; set; } = false;

    /// <summary>
    /// Line hidden?
    /// </summary>
    public bool IsHiddenLine { get; set; }

    #endregion
}