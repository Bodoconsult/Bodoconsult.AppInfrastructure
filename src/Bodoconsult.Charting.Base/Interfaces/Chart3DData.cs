// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Globalization;
using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Contains all data needed for a chart
/// </summary>
public class Chart3DData : IChart3DData
{
    private int _quality = 75;

    /// <summary>
    /// Default ctor
    /// </summary>
    public Chart3DData(IChart3DStyle chartStyle)
    {
        CultureInfo = chartStyle.CultureInfo;
        AxisLineColor = (TypoColor)chartStyle.AxisLineColor.Clone();
        AxisWidth = chartStyle.AxisWidth;
        AxisLabelFontSizeDelta = chartStyle.AxisLabelFontSizeDelta;
        AxisTitleFontSizeDelta = chartStyle.AxisTitleFontSizeDelta;
        AxisPattern = chartStyle.AxisPattern;
        GridlineWidth = chartStyle.GridlineWidth;
        GridLineColor = (TypoColor)chartStyle.GridLineColor.Clone();
        GridlinePattern = chartStyle.GridlinePattern;
        BorderColor = (TypoColor)chartStyle.BorderColor.Clone();
        TitleShadow = chartStyle.TitleShadow;
        ChartShadowColor = (TypoColor)chartStyle.ChartShadowColor.Clone();
        ChartShadow = chartStyle.ChartShadow;
        PaperColor = (TypoColor)chartStyle.PaperColor.Clone();
        ChartBackgroundGradientStyle = chartStyle.ChartBackgroundGradientStyle;
        ChartBackgroundColor = (TypoColor)chartStyle.ChartBackgroundColor.Clone();
        ChartBackgroundSecondColor = (TypoColor)chartStyle.ChartBackgroundSecondColor.Clone();
        ChartBorderColor = (TypoColor)chartStyle.ChartBorderColor.Clone();
        ChartBorderCornerRadius = chartStyle.ChartBorderCornerRadius;
        ChartBorderWidth = chartStyle.ChartBorderWidth;
        ChartShadow = chartStyle.ChartShadow;
        LabelColor = (TypoColor)chartStyle.LabelColor.Clone();
        TickColor = (TypoColor)chartStyle.TickColor.Clone();
        TitleFontName = chartStyle.TitleFontName;
        LegendLength = chartStyle.LegendLength;
        LegendFontSizeDelta = chartStyle.LegendFontSizeDelta;
        LabelColor = (TypoColor)chartStyle.LabelColor.Clone();
        IntervalXLineWidth = chartStyle.IntervalXLineWidth;
        IntervalYLineWidth = chartStyle.IntervalYLineWidth;
        SeriesLineWidth = chartStyle.SeriesLineWidth;
        FontSize = chartStyle.FontSize;
        FontColor = (TypoColor)chartStyle.FontColor.Clone();
        FontName = chartStyle.FontName;
        Left = chartStyle.Left;
        Width = chartStyle.Width;
        Height = chartStyle.Height;
        YNumberFormat = chartStyle.YNumberFormat;
        XNumberFormat = chartStyle.XNumberFormat;
        XTickDistance = chartStyle.XTickDistance;
        YTickDistance = chartStyle.YTickDistance;
        XLimitMin = chartStyle.XLimitMin;
        YLimitMin = chartStyle.YLimitMin;
        XSpacing = chartStyle.XSpacing;
        Xmax = chartStyle.Xmax;
        Xmin = chartStyle.Xmin;
        YSpacing = chartStyle.YSpacing;
        Ymax = chartStyle.Ymax;
        Ymin = chartStyle.Ymin;

        Copyright = chartStyle.Copyright;
        CopyrightColor = (TypoColor)chartStyle.CopyrightColor.Clone();
        CopyrightFontSizeDelta = chartStyle.CopyrightFontSizeDelta;
        

        XLabel = chartStyle.XLabel;
        YLabel = chartStyle.YLabel;
        BackGradientStyle = chartStyle.BackGradientStyle;
        BackgroundColor = (TypoColor)chartStyle.BackgroundColor.Clone();
        BackgroundSecondColor = (TypoColor)chartStyle.BackgroundSecondColor.Clone();
        BorderColor = (TypoColor)chartStyle.BorderColor.Clone();
        BorderLineWidth = chartStyle.BorderLineWidth;
        
        Title = chartStyle.Title;
        TitleColor = chartStyle.TitleColor;
        TitleFontSizeDelta = chartStyle.TitleFontSizeDelta;

        // 3D

        IsXGrid = chartStyle.IsXGrid;
        IsYGrid = chartStyle.IsYGrid;
        MeshLineColor = (TypoColor)chartStyle.MeshLineColor.Clone();
        MeshLineWidth = chartStyle.MeshLineWidth;
        MeshLinePattern = chartStyle.MeshLinePattern;
        ColormapPaintType = chartStyle.ColormapPaintType;
        ZLabel = chartStyle.ZLabel;
        ZNumberFormat = chartStyle.ZNumberFormat;
        ZTickDistance = chartStyle.ZTickDistance;
    }





    /// <summary>
    /// Chart type to use for the chart
    /// </summary>
    public ChartType ChartType { get; set; } = ChartType.LineChart;

    /// <summary>
    /// File name the chart has to be saved to
    /// </summary>
    public string? FileName { get; set; }

    /// <summary>
    /// Contains all properties of the type contained in <see cref="Chart2DData.DataSource"/> to be used as chart series.
    /// First element is always used as X-Axis
    /// </summary>
    public List<string> PropertiesToUseForChart { get; set; } = [];

    /// <summary>
    /// Contains all the labels used for legends in a chart
    /// </summary>
    public List<string> LabelsForSeries { get; set; } = [];

    /// <summary>
    /// Name of the property representing the X-Axis values
    /// </summary>
    public string XName { get; set; } = string.Empty;

    /// <summary>
    /// Export image quality between 1 and 100 for JPEG export
    /// </summary>
    public int Quality
    {
        get => _quality;
        set
        {
            if (value is < 0 or > 100)
            {
                _quality = 100;
                return;
            }
            _quality = value;
        }
    }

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
    /// Second background color of the chart used for gradients. See <see cref="IChartStyle.ChartBackgroundGradientStyle"/>
    /// </summary>
    public TypoColor ChartBackgroundSecondColor { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for copyright relative to <see cref="IChartStyle.FontSize"/>
    /// </summary>
    public float CopyrightFontSizeDelta { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for title relative to <see cref="IChartStyle.FontSize"/>
    /// </summary>
    public float TitleFontSizeDelta { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for legend relative to <see cref="IChartStyle.FontSize"/>
    /// </summary>
    public float LegendFontSizeDelta { get; set; }

    /// <summary>
    /// Color used for labels
    /// </summary>
    public TypoColor LabelColor { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for axis labels relative to <see cref="IChartStyle.FontSize"/>
    /// </summary>
    public float AxisLabelFontSizeDelta { get; set; }

    /// <summary>
    /// Factor to higher or lower font size for axis titles relative to <see cref="IChartStyle.FontSize"/>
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
    /// Base font size used for the charts. Use <see cref="IChartStyle.TitleFontSizeDelta"/>, <see cref="IChartStyle.CopyrightFontSizeDelta"/>, <see cref="IChartStyle.AxisLabelFontSizeDelta"/>, <see cref="IChartStyle.LegendFontSizeDelta"/>
    /// and <see cref="IChartStyle.AxisTitleFontSizeDelta"/> to adjusted font sizes for certain elements relative to base font size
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
    public int Height { get; set; }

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
    /// Second background color of the chart area used for gradients. See <see cref="IChartStyle.BackGradientStyle"/>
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

    /// <summary>
    /// Mesh line color to use for series
    /// </summary>
    public TypoColor MeshLineColor { get; set; }

    /// <summary>
    /// Mesh line width for series
    /// </summary>
    public double MeshLineWidth { get; set; }

    /// <summary>
    /// Mesh line pattern to use for series
    /// </summary>
    public TypoLinePatternEnum MeshLinePattern { get; set; }

    /// <summary>
    /// Numberformat to use for z-axis labels only: default is value of <see cref="Chart2DStyle.XNumberFormat"/>
    /// </summary>
    public string ZNumberFormat { get; set; }

    /// <summary>
    /// Z axis grid visible
    /// </summary>
    public bool IsZGrid { get; set; }

    /// <summary>
    /// Z axis label
    /// </summary>
    public string ZLabel { get; set; }

    /// <summary>
    /// Elevation used for the chart
    /// </summary>
    public double Elevation { get; set; }

    /// <summary>
    /// Azimuth used for the chart
    /// </summary>
    public double Azimuth { get; set; }

    /// <summary>
    /// Max value for z axis
    /// </summary>
    public double Zmax { get; set; }

    /// <summary>
    /// Min value for z axis
    /// </summary>
    public double Zmin { get; set; }

    /// <summary>
    /// Distance from one tick to the next for x-axis
    /// </summary>
    public double XTickDistance { get; set; }

    /// <summary>
    /// Distance from one tick to the next for y-axis
    /// </summary>
    public double YTickDistance { get; set; }

    /// <summary>
    /// Distance from one tick to the next for z-axis
    /// </summary>
    public double ZTickDistance { get; set; }

    /// <summary>
    /// Use interpolation for chart drawing if available. If false then the chart is drawn with the original values only. Default is false
    /// </summary>
    public bool UseInterpolation { get; set; }

    /// <summary>
    /// Number of interpolation steps between to values. Default 5
    /// </summary>
    public int NumberOfInterpolations { get; set; }

    /// <summary>
    /// Show color map: true/false. Default: false
    /// </summary>
    public bool IsColormap { get; set; }

    /// <summary>
    /// Line hidden?
    /// </summary>
    public bool IsHiddenLine { get; set; }

    /// <summary>
    /// Type of colormap paint. Defaults to ColormapPaintEnum.Jet
    /// </summary>
    public ColormapPaintEnum ColormapPaintType { get; set; }

    /// <summary>
    /// Lower limit value for x-axis datapoint generation (used in math formulas)
    /// </summary>
    public double XLimitMin { get; set; }

    /// <summary>
    /// Lower limit value for y-axis datapoint generation (used in math formulas)
    /// </summary>
    public double YLimitMin { get; set; }

    /// <summary>
    /// Spacing of the x-axis datapoint generation(used in math formulas)
    /// </summary>
    public double XSpacing { get; set; }

    /// <summary>
    /// Spacing of the y-axis datapoint generation (used in math formulas)
    /// </summary>
    public double YSpacing { get; set; }

    /// <summary>
    /// Number of datapoints on the x-axis (used in math formulas)
    /// </summary>
    public int XNumber { get; set; }

    /// <summary>
    /// Number of datapoints on the y-axis (used in math formulas)
    /// </summary>
    public int YNumber { get; set; }

    /// <summary>
    /// Data points for chart surface
    /// </summary>
    public TypoPoint3D[,] PointArray { get; set; } = new TypoPoint3D[0, 0];
}