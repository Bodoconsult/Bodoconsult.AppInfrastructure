// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using System.Windows.Media;
using System.Windows.Media.Media3D;
using System.Windows.Shapes;

namespace Bodoconsult.App.Wpf.Charting.Models;

/// <summary>
/// Data series for 3D charts
/// </summary>
public class DataSeries
{
    /// <summary>
    /// Data points for chart surface
    /// </summary>
    public Point3D[,] PointArray { get; set; } = new Point3D[0, 0];
    
    /// <summary>
    /// Line color to use for series
    /// </summary>
    public Brush LineColor { get; set; } = new SolidColorBrush(Colors.DarkGray);

    /// <summary>
    /// Line usde for series
    /// </summary>
    public Polyline LineSeries { get; set; } = new();

    /// <summary>
    /// Line width for series
    /// </summary>
    public double LineThickness { get; set; } = 0.5;

    /// <summary>
    /// Line pattern to use for series
    /// </summary>
    public LinePatternEnum LinePattern { get; set; }

    /// <summary>
    /// 
    /// </summary>
    public double XLimitMin { get; set; } = -5;

    /// <summary>
    /// 
    /// </summary>
    public double YLimitMin { get; set; } = 5;

    /// <summary>
    /// 
    /// </summary>
    public double ZLimitMin { get; set; } = -5;

    /// <summary>
    /// Spacing of the x-axis
    /// </summary>
    public double XSpacing { get; set; } = 1;

    /// <summary>
    /// Spacing of the y-axis
    /// </summary>
    public double YSpacing { get; set; } = 1;

    /// <summary>
    /// Spacing of the z-axis
    /// </summary>
    public double ZSpacing { get; set; } = 1;

    /// <summary>
    /// 
    /// </summary>
    public int XNumber { get; set; } = 10;

    /// <summary>
    /// 
    /// </summary>
    public int YNumber { get; set; } = 10;

    /// <summary>
    /// 
    /// </summary>
    public int ZNumber { get; set; } = 10;

    /// <summary>
    /// Add the line pattern
    /// </summary>
    public void AddLinePattern()
    {
        LineSeries.Stroke = LineColor;
        LineSeries.StrokeThickness = LineThickness;

        switch (LinePattern)
        {
            case LinePatternEnum.Dash:
                LineSeries.StrokeDashArray = [4, 3];
                break;
            case LinePatternEnum.Dot:
                LineSeries.StrokeDashArray = [1, 2];
                break;
            case LinePatternEnum.DashDot:
                LineSeries.StrokeDashArray = [4, 2, 1, 2];
                break;
            case LinePatternEnum.None:
                LineSeries.Stroke = Brushes.Transparent;
                break;
            case LinePatternEnum.Solid:
                break;
            default:
                throw new ArgumentOutOfRangeException();
        }
    }

    /// <summary>
    /// Type of line pattern
    /// </summary>
    public enum LinePatternEnum
    {
        /// <summary>
        /// Solid pattern
        /// </summary>
        Solid = 0,
        
        /// <summary>
        /// Dashed pattern
        /// </summary>
        Dash = 1,
        
        /// <summary>
        /// Dotted pattern
        /// </summary>
        Dot = 2,
        
        /// <summary>
        /// Dashes and otted pattern
        /// </summary>
        DashDot = 3,

        /// <summary>
        /// No pattern
        /// </summary>
        None = 4
    }
}