// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Globalization;

namespace Bodoconsult.App.Abstractions.Interfaces;

/// <summary>
/// Base interface for styles used for charts 
/// </summary>
public interface IChartStyle
{
    /// <summary>
    /// Culture to use for formattings
    /// </summary>
    public CultureInfo CultureInfo { get; set; }

    /// <summary>
    /// Color for axis lines
    /// </summary>
    public TypoColor AxisLineColor { get; set; }

    /// <summary>
    /// Axis width
    /// </summary>
    public double AxisWidth { get; set; }

    /// <summary>
    /// Gridline width
    /// </summary>
    public double GridlineWidth { get; set; }

    /// <summary>
    /// Color of the grid lines
    /// </summary>
    public TypoColor GridLineColor { get; set; }

    /// <summary>
    /// Gridline pattern. Default: TypoLinePatternEnum.Dash
    /// </summary>
    public TypoLinePatternEnum GridlinePattern { get; set; }

    /// <summary>
    /// Color of the chart area border
    /// </summary>
    public TypoColor BorderColor { get; set; }

    /// <summary>
    /// Show a shadow under the title
    /// </summary>
    public bool TitleShadow { get; set; }

    /// <summary>
    /// Color for the shadow of the chart
    /// </summary>
    public TypoColor ChartShadowColor { get; set; }

    /// <summary>
    /// Delta in % of the chart width for the chart shadow: if 0 then there is no shadow
    /// </summary>
    public double ChartShadow { get; set; }

    /// <summary>
    /// Color of the paper in the background of the chart: Standard is <see cref="TypoColors.Transparent"/>
    /// </summary>
    public TypoColor PaperColor { get; set; }

    /// <summary>
    /// Gradient style for the chart background
    /// </summary>
    public GradientStyle ChartBackgroundGradientStyle { get; set; }

    /// <summary>
    /// Background color of the chart
    /// </summary>
    public TypoColor ChartBackgroundColor { get; set; }

    /// <summary>
    /// Second background color of the chart used for gradients. See <see cref="ChartBackgroundGradientStyle"/>
    /// </summary>
    public TypoColor ChartBackgroundSecondColor { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for copyright relative to <see cref="FontSize"/>
    /// </summary>
    public float CopyrightFontSizeDelta { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for title relative to <see cref="FontSize"/>
    /// </summary>
    public float TitleFontSizeDelta { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for legend relative to <see cref="FontSize"/>
    /// </summary>
    public float LegendFontSizeDelta { get; set; }

    /// <summary>
    /// Color used for labels
    /// </summary>
    public TypoColor LabelColor { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for axis labels relative to <see cref="FontSize"/>
    /// </summary>
    public float AxisLabelFontSizeDelta { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for axis titles relative to <see cref="FontSize"/>
    /// </summary>
    public float AxisTitleFontSizeDelta { get; set; }

    /// <summary>
    /// Axis line pattern
    /// </summary>
    public TypoLinePatternEnum AxisPattern { get; set; }

    /// <summary>
    /// Font name used for the chart title
    /// </summary>
    public string TitleFontName { get; set; }

    /// <summary>
    /// Font name used for all text labels in a chart except the title
    /// </summary>
    public string FontName { get; set; }

    /// <summary>
    /// Width of the chart areas borderline
    /// </summary>
    public int BorderLineWidth { get; set; }

    /// <summary>
    /// Line width for X-axis interval
    /// </summary>
    public int IntervalXLineWidth { get; set; }

    /// <summary>
    /// Line width for Y-axis interval
    /// </summary>
    public int IntervalYLineWidth { get; set; }

    /// <summary>
    /// Line width for series lines
    /// </summary>
    public int SeriesLineWidth { get; set; }

    /// <summary>
    /// Base font size used for the charts. Use <see cref="TitleFontSizeDelta"/>, <see cref="CopyrightFontSizeDelta"/>, <see cref="AxisLabelFontSizeDelta"/>, <see cref="LegendFontSizeDelta"/>
    /// and <see cref="AxisTitleFontSizeDelta"/> to adjusted font sizes for certain elements relative to base font size
    /// </summary>
    public float FontSize { get; set; }

    /// <summary>
    /// Left position
    /// </summary>
    public int Left { get; set; }

    /// <summary>
    /// Maximum length for a legend entry
    /// </summary>
    public int LegendLength { get; set; }

    /// <summary>
    /// Height in pixels
    /// </summary>
    public int Height { get; set; } // Goldener Schnitt: Width / 1,618 

    /// <summary>
    /// Width in pixels
    /// </summary>
    public int Width { get; set; }

    /// <summary>
    /// Numberformat used to format values of YAxis (based on en-US culture)
    /// </summary>
    public string YNumberFormat { get; set; }

    /// <summary>
    /// Numberformat used to format values of XAxis (based on en-US culture)
    /// </summary>
    public string XNumberFormat { get; set; }

    /// <summary>
    /// Chart title
    /// </summary>
    public string Title { get; set; }

    /// <summary>
    /// Copyright to print on the chart
    /// </summary>
    public string Copyright { get; set; }

    /// <summary>
    /// x-axis label
    /// </summary>
    public string XLabel { get; set; }

    /// <summary>
    /// y-axis label
    /// </summary>
    public string YLabel { get; set; }

    /// <summary>
    /// Radius in pixels for the border corners. If no rounded corners requested for the chart, set BorderCornerRadius=0
    /// </summary>
    public int ChartBorderCornerRadius { get; set; }

    /// <summary>
    /// Width of the surrounding border of the chart
    /// </summary>
    public int ChartBorderWidth { get; set; }

    /// <summary>
    /// Color of the surrounding border of the chart
    /// </summary>
    public TypoColor ChartBorderColor { get; set; }

    /// <summary>
    /// Background color of the chart area
    /// </summary>
    public TypoColor BackgroundColor { get; set; }

    /// <summary>
    /// Second background color of the chart area used for gradients. See <see cref="BackGradientStyle"/>
    /// </summary>
    public TypoColor BackgroundSecondColor { get; set; }

    /// <summary>
    /// Chart areas style
    /// </summary>
    public GradientStyle BackGradientStyle { get; set; }

    /// <summary>
    /// Font color of the title
    /// </summary>
    public TypoColor TitleColor { get; set; }

    /// <summary>
    /// Font color of all texts except title and copyright
    /// </summary>
    public TypoColor FontColor { get; set; }

    /// <summary>
    /// Font color of the copyright
    /// </summary>
    public TypoColor CopyrightColor { get; set; }

    /// <summary>
    /// Max value for x-axis
    /// </summary>
    public double Xmax { get; set; }

    /// <summary>
    /// Min value for x-axis
    /// </summary>
    public double Xmin { get; set; }

    /// <summary>
    /// Max value for y-axis
    /// </summary>
    public double Ymax { get; set; }

    /// <summary>
    /// Min value for y-axis
    /// </summary>
    public double Ymin { get; set; }

    /// <summary>
    /// x-axis grid visible? Default: false
    /// </summary>
    public bool IsXGrid { get; set; }

    /// <summary>
    /// y-axis grid visible? Default: false
    /// </summary>
    public bool IsYGrid { get; set; }

    /// <summary>
    /// Brush used for chart tick
    /// </summary>
    public TypoColor TickColor { get; set; }
}