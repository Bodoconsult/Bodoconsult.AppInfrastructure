// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using System.Globalization;

namespace Bodoconsult.App.Abstractions.Interfaces;

/// <summary>
/// Chartstyle enhancements for 3D charts like surface and mesh charts
/// </summary>
public class Chart3DStyle: IChart3DStyle
{
    #region Ctor

    /// <summary>
    /// default ctor
    /// </summary>
    public Chart3DStyle()
    {
        const int defaultLineWidth = 1;

        BorderLineWidth = defaultLineWidth;
        IntervalXLineWidth = defaultLineWidth;
        IntervalYLineWidth = defaultLineWidth;
        SeriesLineWidth = defaultLineWidth;
        ChartBorderWidth = defaultLineWidth;
        AxisWidth = defaultLineWidth;
        GridlineWidth = defaultLineWidth;

        var color1 = TypoColor.FromArgb(178, 204, 255);

        ChartBorderColor = color1;
        ChartBackgroundColor = color1;

        // var color1 = TypoColor.FromArgb(208, 223, 255);
        var color2 = TypoColor.FromArgb(228, 237, 255);
        BackgroundColor = color2;
        BackgroundSecondColor = color2;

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
    /// Culture to use for formattings
    /// </summary>
    public CultureInfo CultureInfo { get; set; } = CultureInfo.CurrentCulture;

    /// <summary>
    /// Color for axis lines
    /// </summary>
    public TypoColor AxisLineColor { get; set; } = TypoColors.Black;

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
    public TypoColor GridLineColor { get; set; } = TypoColors.CornflowerBlue;

    /// <summary>
    /// Gridline pattern. Default: TypoLinePatternEnum.Dash
    /// </summary>
    public TypoLinePatternEnum GridlinePattern { get; set; } = TypoLinePatternEnum.Dash;

    /// <summary>
    /// Color of the chart area border
    /// </summary>
    public TypoColor BorderColor { get; set; } = TypoColors.DarkBlue;

    /// <summary>
    /// Show a shadow under the title
    /// </summary>
    public bool TitleShadow { get; set; } = false;

    /// <summary>
    /// Color for the shadow of the chart
    /// </summary>
    public TypoColor ChartShadowColor { get; set; } = TypoColors.DimGray;

    /// <summary>
    /// Delta in % of the chart width for the chart shadow: if 0 then there is no shadow
    /// </summary>
    public double ChartShadow { get; set; } = 0.0075;

    /// <summary>
    /// Color of the paper in the background of the chart: Standard is <see cref="TypoColors.Transparent"/>
    /// </summary>
    public TypoColor PaperColor { get; set; } = TypoColors.Transparent;

    /// <summary>
    /// Gradient style for the chart background
    /// </summary>
    public GradientStyle ChartBackgroundGradientStyle { get; set; } = GradientStyle.TopBottom;

    /// <summary>
    /// Background color of the chart
    /// </summary>
    public TypoColor ChartBackgroundColor { get; set; }

    /// <summary>
    /// Second background color of the chart used for gradients. See <see cref="ChartBackgroundGradientStyle"/>
    /// </summary>
    public TypoColor ChartBackgroundSecondColor { get; set; } = TypoColors.White;

    /// <summary>
    /// Factor to higher or lower font size for copyright relative to <see cref="FontSize"/>
    /// </summary>
    public float CopyrightFontSizeDelta { get; set; } = 0.6F;

    /// <summary>
    /// Factor to higher or lower font size for title relative to <see cref="FontSize"/>
    /// </summary>
    public float TitleFontSizeDelta { get; set; } = 1.5F;

    /// <summary>
    /// Factor to higher or lower font size for legend relative to <see cref="FontSize"/>
    /// </summary>
    public float LegendFontSizeDelta { get; set; } = 0.9F;

    /// <summary>
    /// Color used for labels
    /// </summary>
    public TypoColor LabelColor { get; set; } = TypoColors.Black;

    /// <summary>
    /// Factor to higher or lower font size for axis labels relative to <see cref="FontSize"/>
    /// </summary>
    public float AxisLabelFontSizeDelta { get; set; } = 1.0F;

    /// <summary>
    /// Factor to higher or lower font size for axis titles relative to <see cref="FontSize"/>
    /// </summary>
    public float AxisTitleFontSizeDelta { get; set; } = 1.1F;

    /// <summary>
    /// Axis line pattern
    /// </summary>
    public TypoLinePatternEnum AxisPattern { get; set; } = TypoLinePatternEnum.Solid;

    /// <summary>
    /// Font name used for the chart title
    /// </summary>
    public string TitleFontName { get; set; } = "Cambria";

    /// <summary>
    /// Font name used for all text labels in a chart except the title
    /// </summary>
    public string FontName { get; set; } = "Arial";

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
    public float FontSize { get; set; } = 12;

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
    public int Height { get; set; } = 556; // Goldener Schnitt: Width / 1,618 

    /// <summary>
    /// Width in pixels
    /// </summary>
    public int Width { get; set; } = 900;

    /// <summary>
    /// Numberformat used to format values of YAxis (based on en-US culture)
    /// </summary>
    public string YNumberFormat { get; set; } = "#,##0";

    /// <summary>
    /// Numberformat used to format values of XAxis (based on en-US culture)
    /// </summary>
    public string XNumberFormat { get; set; } = "#,##0";

    /// <summary>
    /// Chart title
    /// </summary>
    public string Title { get; set; } = "Chart title";

    /// <summary>
    /// Copyright to print on the chart
    /// </summary>
    public string Copyright { get; set; } = "© Bodoconsult GmbH";

    /// <summary>
    /// x-axis label
    /// </summary>
    public string XLabel { get; set; } = "X-Axis";

    /// <summary>
    /// y-axis label
    /// </summary>
    public string YLabel { get; set; } = "Y-Axis";

    /// <summary>
    /// Radius in pixels for the border corners. If no rounded corners requested for the chart, set BorderCornerRadius=0
    /// </summary>
    public int ChartBorderCornerRadius { get; set; } = 20;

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
    public GradientStyle BackGradientStyle { get; set; } = GradientStyle.None;

    /// <summary>
    /// Font color of the title
    /// </summary>
    public TypoColor TitleColor { get; set; } = TypoColor.FromArgb(26, 59, 124);

    /// <summary>
    /// Font color of all texts except title and copyright
    /// </summary>
    public TypoColor FontColor { get; set; } = TypoColors.Black;

    /// <summary>
    /// Font color of the copyright
    /// </summary>
    public TypoColor CopyrightColor { get; set; } = TypoColors.Black;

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
    public TypoColor TickColor { get; set; } = TypoColors.Black;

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
    /// Numberformat to use for z-axis labels only: default is value of <see cref="Chart2DStyle.XNumberFormat"/>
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