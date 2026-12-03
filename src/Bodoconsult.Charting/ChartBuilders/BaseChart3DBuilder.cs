// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Extensions;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using ScottPlot.Colormaps;
using ScottPlot.PlotStyles;
using SkiaSharp;
using System.Data;
using System.Globalization;
using System.Windows;

namespace Bodoconsult.Charting.ChartBuilders;

/// <summary>
/// Base class for creating a 3D chart in a WPF canvas
/// </summary>
public abstract class BaseChart3DBuilder : IChart3DBuilder
{
    private SKPaint[] _colormapBrushes;
    //private Line _gridline = new();
    //private Line _axisLine = new();

    /// <summary>
    /// Current transformation matrix
    /// </summary>
    protected Matrix3D TransformationMatrix;

    private Point3D[] _chartBoxCoordinate = [];

    private SKRect _chartArea;

    /// <summary>
    /// The points drawn in the chart
    /// </summary>
    protected Point3D[,] Points = new Point3D[0, 0];

    /// <summary>
    /// Chart style
    /// </summary>
    protected readonly ChartStyle3D ChartStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="chartStyle">Current chart style</param>
    /// <param name="canvas">Current canvas</param>
    protected BaseChart3DBuilder(ChartStyle3D chartStyle, IBitmapService canvas)
    {
        //ChartCanvas = new Canvas();
        ChartStyle = chartStyle;
        ChartCanvas = canvas;
    }

    /// <summary>
    /// Brush used for color map
    /// </summary>
    public ColormapPaint Colormap { get; set; } = new();

    /// <summary>
    /// The current canvas to draw in
    /// </summary>
    public IBitmapService ChartCanvas { get; }

    /// <summary>
    /// Create the surface chart
    /// </summary>
    public void CreateChart()
    {
        AdjustChartDataToRequestedSize();

        Points = (Point3D[,])ChartStyle.PointArray.Clone();

        if (!string.IsNullOrEmpty(ChartStyle.XNumberFormat) && string.IsNullOrEmpty(ChartStyle.ZNumberFormat))
        {
            ChartStyle.ZNumberFormat = ChartStyle.XNumberFormat;
        }

        var color = ChartStyle.BackgroundColor.ToSKColor();

        if (ChartStyle.BackgroundSecondColor != TypoColors.Transparent && !ChartStyle.BackgroundColor.Equals(ChartStyle.BackgroundSecondColor))
        {
            var color2 = ChartStyle.BackgroundSecondColor.ToSKColor();
            ChartCanvas.NewBitmap(ChartStyle.Width, ChartStyle.Height, color, color2);
        }
        else
        {
            ChartCanvas.NewBitmap(ChartStyle.Width, ChartStyle.Height, color);
        }


        //if (!Equals(ChartStyle.BackgroundColor, TypoColors.Transparent))
        //{
        //    var rect = new Rectangle
        //    {
        //        Width = ChartStyle.Width,
        //        Height = ChartStyle.Height,
        //        Fill = ChartStyle.BackgroundColor.ToSolidBrush(),
        //        Stroke = ChartStyle.BackgroundColor.ToSolidBrush(),
        //    };

        //    ChartCanvas.Children.Add(rect);

        //    Canvas.SetLeft(rect, 0);
        //    Canvas.SetTop(rect, 0);
        //}

        // Get the transformation matrix for 3D to 2D
        TransformationMatrix = Chart3DHelper.AzimuthElevation(ChartStyle.Elevation, ChartStyle.Azimuth);

        // Now gte the chart box coordinates
        _chartBoxCoordinate = Chart3DHelper.GetCoordinatesOfChartBox(ChartStyle);

        // Now build the chart
        AddChartArea();
        AddTicks();
        AddGridlines();
        AddAxes();
        AddLabels();
        AddChartCore();
        AddColorBar(ChartStyle.Zmin, ChartStyle.Zmax);
    }

    /// <summary>
    /// Adds the core elements to the chart
    /// </summary>
    public virtual void AddChartCore()
    {
        // Do nothing
    }

    private void AdjustChartDataToRequestedSize()
    {
        var ratio = (float)(1.0 + (ChartStyle.Width / 1024.0 - 1) * 0.92);

        //ChartStyle.LabelFontSize *= ratio;
        //ChartStyle.TitleFontSize *= ratio;
        //ChartStyle.TickFontSize *= ratio;
        //ChartStyle.CopyrightFontSize *= ratio;
        ChartStyle.ChartBorderWidth = (int)(ChartStyle.ChartBorderWidth * ratio);
        ChartStyle.GridlineWidth *= ratio;
        ChartStyle.AxisWidth *= ratio;
    }

    private void AddChartArea()
    {
        const double marginX = 0.04;
        const double marginY = 0.04;

        var realMarginX = (int)(marginX * ChartStyle.Width);
        var realMarginY = (int)(marginY * ChartStyle.Height);

        // Add Title if requested
        var top = realMarginX;

        // Shadow first if requested
        if (!ChartStyle.Title.Equals("No Title", StringComparison.OrdinalIgnoreCase))
        {
            var titleFontSize = Math.Round((double)ChartStyle.FontSize * ChartStyle.TitleFontSizeDelta, 0);

            var font = new SKFont
            {
                Size = (float)titleFontSize,
                Typeface = SKTypeface.FromFamilyName(ChartStyle.TitleFontName),
                Embolden = true
            };

            using SKPaint paint = new();
            paint.Color = ChartStyle.TitleColor.ToSKColor();
            paint.IsAntialias = true;

            font.MeasureText(ChartStyle.Copyright, out var rectTitle, paint);

            top = (int)(realMarginY + rectTitle.Height / 2);

            if (ChartStyle.TitleShadow)
            {
                var offset = (int)(0.1 * titleFontSize);
                ChartCanvas.DrawText(ChartStyle.Title, ChartStyle.Width / 2 + offset, top + offset, font, SKColors.Gray, SKTextAlign.Center);
            }

            // Now write the title
            ChartCanvas.DrawText(ChartStyle.Title, ChartStyle.Width / 2, top, font, ChartStyle.TitleColor.ToSKColor(), SKTextAlign.Center);

            top = (int)(realMarginY + rectTitle.Height);
        }

        // Chart area
        var bottom = ChartStyle.Height - realMarginY;
        var right = ChartStyle.Width - realMarginX;

        _chartArea = new SKRect(realMarginX, top, right, bottom);

        var color = ChartStyle.ChartBackgroundColor.ToSKColor();

        if (ChartStyle.ChartBackgroundSecondColor != TypoColors.Transparent && !ChartStyle.ChartBackgroundColor.Equals(ChartStyle.ChartBackgroundSecondColor))
        {
            ChartCanvas.DrawRectangle(_chartArea, color, color, 1);
        }
        else
        {
            var color2 = ChartStyle.ChartBackgroundSecondColor.ToSKColor();
            ChartCanvas.DrawRectangleWithVerticalGradient(_chartArea, color, color2, color);
        }

        // Copyright
        AddCopyright(right, bottom);
    }

    private void AddCopyright(double right, double bottom)
    {
        if (string.IsNullOrEmpty(ChartStyle.Copyright))
        {
            return;
        }

        var font = new SKFont()
        {
            Size = ChartStyle.CopyrightFontSizeDelta * ChartStyle.FontSize,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName)
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        font.MeasureText(ChartStyle.Copyright, out var rect, paint);

        var left = right - rect.Width * 1.05;
        var top = bottom - rect.Height * 1.5;

        ChartCanvas.DrawText(ChartStyle.Copyright, new SKRect((float)left, (float)top, (float)right, (float)bottom), font, paint, SKTextAlign.Left);
    }

    /// <summary>
    /// Create a color bar for the chart
    /// </summary>
    /// <param name="zmin">Minimum z value</param>
    /// <param name="zmax">Maximum z value</param>
    public void AddColorBar(double zmin, double zmax)
    {
        if (!ChartStyle.IsColormap)
        {
            return;
        }

        //var tb = new TextBlock
        //{
        //    Text = "A",
        //    FontFamily = new FontFamily(ChartStyle.FontName),
        //    FontSize = ChartStyle.FontSize * ChartStyle.AxisLabelFontSizeDelta
        //};
        //tb.Measure(new Size(double.PositiveInfinity, double.PositiveInfinity));
        //var tickSize = tb.DesiredSize;

        //var x = 6 * ChartStyle.Width / 7;
        //var y = ChartCanvas.Height / 10;
        //var width = ChartStyle.Width / 25;
        //var height = 8 * ChartStyle.Height / 10;
        //var pts = new Point3D[64];
        //var dz = (zmax - zmin) / 63;

        //// Create the color bar:
        //for (var i = 0; i < 64; i++)
        //{
        //    pts[i] = new Point3D(x, y, zmin + i * dz);
        //}
        //for (var i = 0; i < 63; i++)
        //{
        //    var brush = GetBrushDependingOnValue(pts[i].Z, zmin, zmax);
        //    var y1 = y + height - (pts[i].Z - zmin) * height / (zmax - zmin);
        //    var y2 = y + height - (pts[i + 1].Z - zmin) * height / (zmax - zmin);
        //    var plg = new Polygon();
        //    plg.Points.Add(new Point(x, y2));
        //    plg.Points.Add(new Point(x + width, y2));
        //    plg.Points.Add(new Point(x + width, y1));
        //    plg.Points.Add(new Point(x, y1));
        //    plg.Fill = brush;
        //    plg.Stroke = brush;
        //    ChartCanvas.Children.Add(plg);
        //}
        //var rect = new Rectangle
        //{
        //    Width = width + 2,
        //    Height = height + 2,
        //    Stroke = Brushes.Black
        //};
        //Canvas.SetLeft(rect, x - 1);
        //Canvas.SetTop(rect, y - 1);
        //ChartCanvas.Children.Add(rect);

        //// Add ticks and labels to the color bar:
        //var tickLength = 0.15 * width;
        //for (var z = zmin; z <= zmax; z += (zmax - zmin) / 6)
        //{
        //    var yy = y + height - (z - zmin) * height / (zmax - zmin);
        //    AddTickLine(new Point(x, yy), new Point(x + tickLength, yy));
        //    AddTickLine(new Point(x + width, yy), new Point(x + width - tickLength, yy));
        //    tb = new TextBlock
        //    {
        //        Text = Math.Round(z, 2).ToString(CultureInfo.InvariantCulture),
        //        FontFamily = new FontFamily(ChartStyle.FontName),
        //        FontSize = ChartStyle.FontSize * ChartStyle.AxisLabelFontSizeDelta
        //    };
        //    ChartCanvas.Children.Add(tb);
        //    Canvas.SetLeft(tb, x + width + 5);
        //    Canvas.SetTop(tb, yy - tickSize.Height / 2);
        //}
    }

    /// <summary>
    /// Add a tick line to the axis
    /// </summary>
    /// <param name="pt1"></param>
    /// <param name="pt2"></param>
    public void AddTickLine(Point pt1, Point pt2)
    {
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, ChartStyle.AxisLineColor.ToSKColor(), 2 * ChartStyle.AxisWidth);

        //var line = new Line
        //{
        //    X1 = pt1.X,
        //    Y1 = pt1.Y,
        //    X2 = pt2.X,
        //    Y2 = pt2.Y,
        //    Stroke = Brushes.Black
        //};
        //ChartCanvas.Children.Add(line);
    }

    /// <summary>
    /// Get the paint depending on the color map
    /// </summary>
    /// <param name="z">Current z value</param>
    /// <param name="zmin">Minimum z value</param>
    /// <param name="zmax">Maximum z value</param>
    /// <returns>Colormap paint</returns>
    public SKPaint GetBrushDependingOnValue(double z, double zmin, double zmax)
    {
        Colormap.Ydivisions = (int)((zmax - zmin) / (Colormap.ColormapLength - 1));
        Colormap.Ymin = zmin;
        Colormap.Ymax = zmax;
        Colormap.Ydivisions = 64;

        _colormapBrushes ??= Colormap.ColormapPaints();

        ArgumentNullException.ThrowIfNull(_colormapBrushes);

        var colorIndex = (int)(((Colormap.ColormapLength - 1) * (z - zmin) + zmax - z) / (zmax - zmin));
        if (colorIndex < 0)
        {
            colorIndex = 0;
        }
        if (colorIndex >= Colormap.ColormapLength)
        {
            colorIndex = Colormap.ColormapLength - 1;
        }

        var brush = _colormapBrushes[colorIndex];
        return brush;
    }

    /// <summary>
    /// 
    /// </summary>
    /// <param name="pta"></param>
    /// <param name="zmin"></param>
    /// <param name="zmax"></param>
    protected void Interpolate(Point3D[] pta, double zmin, double zmax)
    {
        var npoints = ChartStyle.NumberOfInterpolations;
        var pts = new Point3D[npoints + 1, npoints + 1];
        var pts1 = new Point3D[npoints + 1, npoints + 1];
        var x0 = pta[0].X;
        var y0 = pta[0].Y;
        var x1 = pta[2].X;
        var y1 = pta[2].Y;
        var dx = (x1 - x0) / npoints;
        var dy = (y1 - y0) / npoints;
        var c00 = pta[0].Z;
        var c10 = pta[3].Z;
        var c11 = pta[2].Z;
        var c01 = pta[1].Z;

        for (var i = 0; i <= npoints; i++)
        {
            var x = x0 + i * dx;
            for (var j = 0; j <= npoints; j++)
            {
                var y = y0 + j * dy;
                var c = (y1 - y) * ((x1 - x) * c00 + (x - x0) * c10) / (x1 - x0) / (y1 - y0) + (y - y0) * ((x1 - x) * c01 + (x - x0) * c11) / (x1 - x0) / (y1 - y0);
                pts[i, j] = new Point3D(x, y, c);
                pts1[i, j] = new Point3D(x, y, c);
                pts[i, j] = Chart3DHelper.Normalize3D(pts[i, j], ChartStyle, TransformationMatrix);
            }
        }

        for (var i = 0; i < npoints; i++)
        {
            for (var j = 0; j < npoints; j++)
            {
                //var plg = new Polygon();
                //Brush brush = GetBrushDependingOnValue(pts1[i, j].Z, zmin, zmax);
                //plg.Fill = brush;
                //plg.StrokeThickness = 0.1;
                //plg.Stroke = brush;
                //plg.Points.Add(new Point(pts[i, j].X, pts[i, j].Y));
                //plg.Points.Add(new Point(pts[i + 1, j].X, pts[i + 1, j].Y));
                //plg.Points.Add(new Point(pts[i + 1, j + 1].X, pts[i + 1, j + 1].Y));
                //plg.Points.Add(new Point(pts[i, j + 1].X, pts[i, j + 1].Y));
                //ChartCanvas.Children.Add(plg);
            }
        }
    }

    #region Axis relevante methods

    /// <summary>
    /// Add the pattern to a gridline
    /// </summary>
    protected void AddGridlinePattern()
    {
        //if (ChartStyle.GridlineWidth < 0.001 || ChartStyle.GridlinePattern == TypoLinePatternEnum.None)
        //{
        //    _gridline.Stroke = TypoColors.Transparent.ToSolidBrush();
        //    _gridline.StrokeThickness = 0;
        //    return;
        //}

        //_gridline.Stroke = ChartStyle.GridLineColor.ToSolidBrush();
        //_gridline.StrokeThickness = ChartStyle.GridlineWidth;

        //switch (ChartStyle.GridlinePattern)
        //{
        //    case TypoLinePatternEnum.Dash:
        //        _gridline.StrokeDashArray = [4, 3];
        //        break;
        //    case TypoLinePatternEnum.Dot:
        //        _gridline.StrokeDashArray = [1, 2];
        //        break;
        //    case TypoLinePatternEnum.DashDot:
        //        _gridline.StrokeDashArray = [4, 2, 1, 2];
        //        break;
        //    case TypoLinePatternEnum.Solid:
        //        break;
        //    default:
        //        throw new ArgumentOutOfRangeException();
        //}
    }

    /// <summary>
    /// Adds the pattern to an axis
    /// </summary>
    protected void AddAxisPattern()
    {
        //if (ChartStyle.AxisWidth < 0.001 || ChartStyle.AxisPattern == TypoLinePatternEnum.None)
        //{
        //    _axisLine.Stroke = TypoColors.Transparent.ToSolidBrush();
        //    _axisLine.StrokeThickness = 0;
        //    return;
        //}

        //_axisLine.Stroke = ChartStyle.AxisLineColor.ToSolidBrush();
        //_axisLine.StrokeThickness = ChartStyle.AxisWidth;

        //switch (ChartStyle.AxisPattern)
        //{
        //    case TypoLinePatternEnum.Dash:
        //        _axisLine.StrokeDashArray = [4, 3];
        //        break;
        //    case TypoLinePatternEnum.Dot:
        //        _axisLine.StrokeDashArray = [1, 2];
        //        break;
        //    case TypoLinePatternEnum.DashDot:
        //        _axisLine.StrokeDashArray = [4, 2, 1, 2];
        //        break;
        //    case TypoLinePatternEnum.Solid:
        //        break;
        //    default:
        //        throw new ArgumentOutOfRangeException();
        //}
    }

    #endregion

    #region Axes handling

    private void AddAxes()
    {
        var pts = Chart3DHelper.GetCoordinatesOfChartBox(ChartStyle);
        for (var i = 0; i < pts.Length; i++)
        {
            pts[i] = Chart3DHelper.Normalize3D(pts[i], ChartStyle, TransformationMatrix);
        }
        DrawAxisLine(pts[0], pts[1]);
        DrawAxisLine(pts[1], pts[2]);
        DrawAxisLine(pts[2], pts[3]);
    }

    private void DrawAxisLine(Point3D pt1, Point3D pt2)
    {
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, ChartStyle.AxisLineColor.ToSKColor(), 2 * ChartStyle.AxisWidth);

        //_axisLine = new Line
        //{
        //    Stroke = ChartStyle.AxisLineColor.ToSolidBrush(),
        //    StrokeThickness = ChartStyle.AxisWidth
        //};
        //AddAxisPattern();
        //_axisLine.X1 = pt1.X;
        //_axisLine.Y1 = pt1.Y;
        //_axisLine.X2 = pt2.X;
        //_axisLine.Y2 = pt2.Y;
        //ChartCanvas.Children.Add(_axisLine);
    }

    #endregion

    #region Add Ticks:

    private void AddTicks()
    {
        AddXAxisTicks();
        AddYAxisTicks();
        AddZAxisTicks();
    }

    private void AddZAxisTicks()
    {
        var xoffset = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.05;
        var yoffset = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.05;

        //xoffset = 0.1 * _chartStyle.XTick;
        //yoffset = 0.1 * _chartStyle.YTick;

        var xticklength = xoffset;
        var yticklength = yoffset;

        if (ChartStyle.Elevation >= 0)
        {
            switch (ChartStyle.Azimuth)
            {
                case >= -180 and < -90:
                    xticklength = 0;
                    yticklength = yoffset;
                    break;
                case >= -90 and < 0:
                    xticklength = xoffset;
                    yticklength = 0;
                    break;
                case >= 0 and < 90:
                    xticklength = 0;
                    yticklength = -yoffset;
                    break;
                case >= 90 and <= 180:
                    xticklength = xoffset;
                    yticklength = 0;
                    break;
            }
        }
        else
        {
            switch (ChartStyle.Azimuth)
            {
                case >= -180 and < -90:
                    yticklength = 0;
                    xticklength = xoffset;
                    break;
                case >= -90 and < 0:
                    yticklength = -yoffset;
                    xticklength = 0;
                    break;
                case >= 0 and < 90:
                    yticklength = 0;
                    xticklength = -xoffset;
                    break;
                case >= 90 and <= 180:
                    yticklength = yoffset;
                    xticklength = 0;
                    break;
            }
        }

        var pta = new Point3D[2];
        for (var z = ChartStyle.Zmin; z <= ChartStyle.Zmax; z += ChartStyle.ZTickDistance)
        {
            var coord = _chartBoxCoordinate[2];
            pta[0] = new Point3D(coord.X, coord.Y, z);
            pta[1] = new Point3D(coord.X - xticklength, coord.Y - yticklength, z);
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
            }
            AddTickLine(pta[0], pta[1]);
        }
    }

    private void AddYAxisTicks()
    {
        var offset = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.05;
        var ticklength = offset;

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -180 and < 0)
            {
                ticklength = -offset;
            }
        }
        else
        {
            if (ChartStyle is { Azimuth: >= 0 and < 180 })
            {
                ticklength = -offset;
            }
        }

        var pta = new Point3D[2];
        for (var y = ChartStyle.Ymin; y <= ChartStyle.Ymax; y += ChartStyle.YTickDistance)
        {
            var coord = _chartBoxCoordinate[1];

            pta[0] = new Point3D(coord.X + ticklength, y, coord.Z);
            pta[1] = new Point3D(coord.X, y, coord.Z);
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
            }
            AddTickLine(pta[0], pta[1]);
        }
    }

    private void AddXAxisTicks()
    {
        var pta = new Point3D[2];

        // Add x ticks:
        var offset = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.05;
        var ticklength = offset;

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -90 and < 90)
            {
                ticklength = -offset;
            }
        }
        else
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 90 and <= 180)
            {
                ticklength = -(ChartStyle.Ymax - ChartStyle.Ymin) / 30;
            }
        }

        for (var x = ChartStyle.Xmin; x <= ChartStyle.Xmax; x += ChartStyle.XTickDistance)
        {
            var coord = _chartBoxCoordinate[1];
            pta[0] = new Point3D(x, coord.Y + ticklength, coord.Z);
            pta[1] = new Point3D(x, coord.Y, coord.Z);
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
            }
            AddTickLine(pta[0], pta[1]);
        }
    }

    private void AddTickLine(Point3D pt1, Point3D pt2)
    {
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, ChartStyle.AxisLineColor.ToSKColor(), ChartStyle.AxisWidth);
    }

    #endregion

    #region Gridline handling

    private void AddGridlines()
    {
        DrawBackgroundForXAxisGrid();
        DrawBackgroundForYAxisGrid();
        DrawBackgroundForZAxisGrid();

        DrawXAxisGridLines();
        DrawYAxisGridLines();
        DrawZAxisGridLines();
    }

    private void DrawZAxisGridLines()
    {
        if (!ChartStyle.IsZGrid)
        {
            return;
        }
        var pta = new Point3D[3];
        for (var z = ChartStyle.Zmin; z <= ChartStyle.Zmax; z += ChartStyle.ZTickDistance)
        {
            //_chartBoxCoordinate = CoordinatesOfChartBox();
            pta[0] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, z);
            if (ChartStyle.Elevation >= 0)
            {
                if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, z);
                    pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, z);
                }
                else
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, z);
                    pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[1].Y, z);
                }
            }
            else
            {
                if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, z);
                    pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, z);
                }
                else
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, z);
                    pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, z);
                }
            }
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
            }
            DrawGridline(pta[0], pta[1]);
            DrawGridline(pta[1], pta[2]);
        }
    }

    private void DrawYAxisGridLines()
    {
        var pta = new Point3D[3];

        if (!ChartStyle.IsYGrid)
        {
            return;
        }

        for (var y = ChartStyle.Ymin; y <= ChartStyle.Ymax; y += ChartStyle.YTickDistance)
        {
            //_chartBoxCoordinate = CoordinatesOfChartBox();
            pta[0] = new Point3D(_chartBoxCoordinate[1].X, y, _chartBoxCoordinate[1].Z);
            if (ChartStyle.Elevation >= 0)
            {
                if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[3].Z);
                }
            }
            else
            {
                if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new Point3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[3].Z);
                }
            }
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
            }
            DrawGridline(pta[0], pta[1]);
            DrawGridline(pta[1], pta[2]);
        }
    }

    private void DrawXAxisGridLines()
    {
        if (!ChartStyle.IsXGrid)
        {
            return;
        }

        var pta = new Point3D[4];

        for (var x = ChartStyle.Xmin; x <= ChartStyle.Xmax; x += ChartStyle.XTickDistance)
        {
            //_chartBoxCoordinate = CoordinatesOfChartBox();
            pta[0] = new Point3D(x, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
            if (ChartStyle.Elevation >= 0)
            {
                if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new Point3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new Point3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new Point3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new Point3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                }
            }
            else
            {
                if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new Point3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new Point3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new Point3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new Point3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new Point3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                }
            }

            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
            }

            //_chartStyle.GridlineColor = Brushes.Red;
            DrawGridline(pta[0], pta[1]);
            //_chartStyle.GridlineColor = Brushes.Black;
            DrawGridline(pta[1], pta[2]);
        }
    }

    private void DrawBackgroundForXAxisGrid()
    {
        double yBack;
        var pta = new Point3D[4];

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                yBack = ChartStyle.Ymin;
                pta[0] = new Point3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
            }
            else
            {
                yBack = ChartStyle.Ymax;
                pta[0] = new Point3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
            }
        }
        else
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                yBack = ChartStyle.Ymax;
                pta[0] = new Point3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
            }
            else
            {
                yBack = ChartStyle.Ymin;
                pta[0] = new Point3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
            }
        }
        for (var i = 0; i < pta.Length; i++)
        {
            pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
        }

        DrawBackgroundForGridLines(pta[0], pta[1], pta[2], pta[3]);
    }

    private void DrawBackgroundForYAxisGrid()
    {
        double xBack;
        var pta = new Point3D[4];

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                xBack = ChartStyle.Xmax;
                pta[0] = new Point3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
            }
            else
            {
                xBack = ChartStyle.Xmax;
                pta[0] = new Point3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
            }
        }
        else
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                xBack = ChartStyle.Xmin;
                pta[0] = new Point3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
            }
            else
            {
                xBack = ChartStyle.Xmin;
                pta[0] = new Point3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new Point3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new Point3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new Point3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
            }
        }
        for (var i = 0; i < pta.Length; i++)
        {
            pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
        }

        DrawBackgroundForGridLines(pta[0], pta[1], pta[2], pta[3]);
    }

    private void DrawBackgroundForZAxisGrid()
    {
        double zBack;
        var pta = new Point3D[4];

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                zBack = ChartStyle.Zmin;
                pta[0] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, zBack);
                pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, zBack);
                pta[3] = new Point3D(_chartBoxCoordinate[1].X, _chartBoxCoordinate[3].Y, zBack);
            }
            else
            {
                zBack = ChartStyle.Zmin;
                pta[0] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, zBack);
                pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[1].Y, zBack);
                pta[3] = new Point3D(_chartBoxCoordinate[3].X, _chartBoxCoordinate[1].Y, zBack);
            }
        }
        else
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                zBack = ChartStyle.Zmin;
                pta[0] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, zBack);
                pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, zBack);
                pta[3] = new Point3D(_chartBoxCoordinate[1].X, _chartBoxCoordinate[0].Y, zBack);
            }
            else
            {
                zBack = ChartStyle.Zmin;
                pta[0] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, zBack);
                pta[2] = new Point3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, zBack);
                pta[3] = new Point3D(_chartBoxCoordinate[1].X, _chartBoxCoordinate[3].Y, zBack);
            }
        }
        for (var i = 0; i < pta.Length; i++)
        {
            pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartStyle, TransformationMatrix);
        }

        DrawBackgroundForGridLines(pta[0], pta[1], pta[2], pta[3]);
    }

    private void DrawBackgroundForGridLines(Point3D point1, Point3D point2, Point3D point3, Point3D point4)
    {
        using SKPaint paint = new();
        paint.Color = ChartStyle.BackgroundColor.ToSKColor();
        paint.IsAntialias = true;
        paint.Style = SKPaintStyle.Fill;

        var path = new SKPath();
        path.AddPoly(new[] { new SKPoint((float)point1.X, (float)point1.Y), new SKPoint((float)point2.X, (float)point2.Y), new SKPoint((float)point3.X, (float)point3.Y), new SKPoint((float)point4.X, (float)point4.Y) });

        ChartCanvas.DrawPath(path, paint);


        ////_chartStyle.ChartAreaBackground
        //var polygon = new Polygon
        //{
        //    Fill = ChartStyle.BackgroundColor.ToSolidBrush()
        //};
        //polygon.Points.Add(new Point(point1.X, point1.Y));
        //polygon.Points.Add(new Point(point2.X, point2.Y));
        //polygon.Points.Add(new Point(point3.X, point3.Y));
        //polygon.Points.Add(new Point(point4.X, point4.Y));
        //ChartCanvas.Children.Add(polygon);

        //Debug.Print("{0}, {1}", point1.X, point1.Y);
        //Debug.Print("{0}, {1}", point2.X, point2.Y);
        //Debug.Print("{0}, {1}", point3.X, point3.Y);
        //Debug.Print("{0}, {1}", point4.X, point4.Y);
    }

    private void DrawGridline(Point3D pt1, Point3D pt2)
    {
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, ChartStyle.GridLineColor.ToSKColor(), ChartStyle.GridlineWidth);


        //_gridline = new Line
        //{
        //    Stroke = ChartStyle.GridLineColor.ToSolidBrush(),
        //    StrokeThickness = ChartStyle.GridlineWidth
        //};
        //AddGridlinePattern();
        //_gridline.X1 = pt1.X;
        //_gridline.Y1 = pt1.Y;
        //_gridline.X2 = pt2.X;
        //_gridline.Y2 = pt2.Y;
        //ChartCanvas.Children.Add(_gridline);
    }

    #endregion

    #region Label handling

    private void AddLabels()
    {
        // Axis labels
        AddXAxisLabel();
        AddYAxisLabel();
        AddZAxisLabel();

        // Tick labels
        AddXAxisTickLabels();
        AddYAxisTickLabels();
        AddZAxisTickLabels();
    }

    private void AddZAxisLabel()
    {
        double zticklength = 10;

        var offsetX = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.4;
        var labelSpaceX = 1.3f * offsetX;

        var offsetY = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.3;
        var labelSpaceY = -offsetY;

        var font = new SKFont
        {
            Size = ChartStyle.FontSize * ChartStyle.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        // Find the longest label
        for (var z = ChartStyle.Zmin; z < ChartStyle.Zmax; z += ChartStyle.ZTickDistance)
        {
            font.MeasureText(z.ToString(ChartStyle.ZNumberFormat, ChartStyle.CultureInfo), out var bounds);
            if (zticklength < bounds.Width)
            {
                zticklength = bounds.Width;
            }
        }

        var zlength = -zticklength;
        if (ChartStyle.Elevation >= 0)
        {
            switch (ChartStyle.Azimuth)
            {
                case >= -180 and < -90:
                    zlength = -zticklength;
                    labelSpaceX = -1.3f * offsetX;
                    labelSpaceY = -offsetY;
                    break;
                case >= -90 and < 0:
                    zlength = zticklength;
                    labelSpaceX = 2 * offsetX / 3f;
                    labelSpaceY = offsetY;
                    break;
                case >= 0 and < 90:
                    zlength = zticklength;
                    labelSpaceX = 2 * offsetX / 3f;
                    labelSpaceY = -offsetY;
                    break;
                case >= 90 and <= 180:
                    zlength = -zticklength;
                    labelSpaceX = -1.3f * offsetX;
                    labelSpaceY = offsetY;
                    break;
            }
        }
        else
        {
            switch (ChartStyle.Azimuth)
            {
                case >= -180 and < -90:
                    zlength = -zticklength;
                    labelSpaceX = -1.3f * offsetX;
                    labelSpaceY = offsetY;
                    break;
                case >= -90 and < 0:
                    zlength = zticklength;
                    labelSpaceX = 2 * offsetX / 3f;
                    labelSpaceY = -offsetY;
                    break;
                case >= 0 and < 90:
                    zlength = zticklength;
                    labelSpaceX = 2 * offsetX / 3f;
                    labelSpaceY = offsetY;
                    break;
                case >= 90 and <= 180:
                    zlength = -zticklength;
                    labelSpaceX = -1.3f * offsetX;
                    labelSpaceY = -offsetY;
                    break;
            }
        }

        var pt = new Point3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, (ChartStyle.Zmin + ChartStyle.Zmax) / 2 + labelSpaceY);
        pt = Chart3DHelper.Normalize3D(pt, ChartStyle, TransformationMatrix);

        var x = (int)(pt.X- zlength * 2);
        var y = (int)(pt.Y);

        ChartCanvas.DrawTextRotated(ChartStyle.ZLabel, x, y, font, paint, SKTextAlign.Center, 270);
    }

    private void AddYAxisLabel()
    {
        var pta = AddXAxisLabel();

        // Add y-axis label:
        var offset = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.25;
        //var offset1 = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.15;
        var labelSpace = offset;

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -180 and < 0)
            {
                labelSpace = -offset;
            }
            //if (ChartStyle.Azimuth is >= -90 and <= 90)
            //{
            //    yc = -offset1;
            //}
        }
        else
        {
            //yc = -offset1;
            if (ChartStyle.Azimuth is >= 0 and < 180)
            {
                labelSpace = -offset;
            }
            //if (ChartStyle.Azimuth is >= -90 and <= 90)
            //{
            //    yc = offset1;
            //}
        }
        pta[0] = new Point3D(_chartBoxCoordinate[1].X + labelSpace, ChartStyle.Ymin, _chartBoxCoordinate[1].Z);


        pta[1] = new Point3D(_chartBoxCoordinate[1].X + labelSpace, ChartStyle.Ymin + (ChartStyle.Ymax - ChartStyle.Ymin) / 2, _chartBoxCoordinate[1].Z);
        pta[0] = Chart3DHelper.Normalize3D(pta[0], ChartStyle, TransformationMatrix);
        pta[1] = Chart3DHelper.Normalize3D(pta[1], ChartStyle, TransformationMatrix);

        var theta = Math.Atan((pta[1].Y - pta[0].Y) / (pta[1].X - pta[0].X));
        theta = theta * 180 / Math.PI;

        var font = new SKFont
        {
            Size = ChartStyle.FontSize * ChartStyle.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        font.MeasureText(ChartStyle.Copyright, out var rectLabel, paint);

        var x = (int)(pta[1].X); //  - rectLabel.Width * Math.Cos(theta)
        var y = (int)(pta[1].Y); //  - rectLabel.Height * Math.Sin(theta)

        ChartCanvas.DrawTextRotated(ChartStyle.YLabel, x, y, font, paint, SKTextAlign.Center, theta);
    }

    private Point3D[] AddXAxisLabel()
    {
        var offset = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.4;
        var labelSpace = offset;
        var offset1 = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.2;
        var xc = offset1;
        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -90 and < 90)
            {
                labelSpace = -offset;
            }
            if (ChartStyle.Azimuth is >= 0 and <= 180)
            {
                xc = -offset1;
            }
        }
        else
        {
            if (ChartStyle.Azimuth is >= -180 and < -90 or >= 90 and <= 180)
            {
                labelSpace = -offset;
            }
            if (ChartStyle.Azimuth is >= -180 and <= 0)
            {
                xc = -offset1;
            }
        }
        var pta = new Point3D[2];
        pta[0] = new Point3D(ChartStyle.Xmin, _chartBoxCoordinate[1].Y + labelSpace, _chartBoxCoordinate[1].Z);
        pta[1] = new Point3D((ChartStyle.Xmin + ChartStyle.Xmax) / 2 - xc, _chartBoxCoordinate[1].Y + labelSpace, _chartBoxCoordinate[1].Z);
        pta[0] = Chart3DHelper.Normalize3D(pta[0], ChartStyle, TransformationMatrix);
        pta[1] = Chart3DHelper.Normalize3D(pta[1], ChartStyle, TransformationMatrix);
        var theta = Math.Atan((pta[1].Y - pta[0].Y) / (pta[1].X - pta[0].X));
        theta = theta * 180 / Math.PI;

        var font = new SKFont
        {
            Size = ChartStyle.FontSize * ChartStyle.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        font.MeasureText(ChartStyle.Copyright, out var rectLabel, paint);

        var x = (int)(pta[1].X); //  - rectLabel.Width * Math.Cos(theta)
        var y = (int)(pta[1].Y); //  - rectLabel.Height * Math.Sin(theta)

        ChartCanvas.DrawTextRotated(ChartStyle.XLabel, x, y, font, paint, SKTextAlign.Center, theta);

        return pta;
    }

    private void AddZAxisTickLabels()
    {
        var offsetX = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.11;
        var offsetY = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.05;
        var labelSpaceX = offsetX;
        var labelSpaceY = offsetY;

        var font = new SKFont
        {
            Size = ChartStyle.FontSize * ChartStyle.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        if (ChartStyle.Elevation >= 0)
        {
            switch (ChartStyle.Azimuth)
            {
                case >= -180 and < -90:
                    labelSpaceX = 0;
                    labelSpaceY = offsetY;
                    break;
                case >= -90 and < 0:
                    labelSpaceX = offsetX;
                    labelSpaceY = -offsetY;
                    break;
                case >= 0 and < 90:
                    labelSpaceX = 0;
                    labelSpaceY = -offsetY;
                    break;
                case >= 90 and <= 180:
                    labelSpaceX = -offsetX;
                    labelSpaceY = 0;
                    break;
            }
        }
        else
        {
            switch (ChartStyle.Azimuth)
            {
                case >= -180 and < -90:
                    labelSpaceY = 0;
                    labelSpaceX = offsetX;
                    break;
                case >= -90 and < 0:
                    labelSpaceY = -offsetY;
                    labelSpaceX = 0;
                    break;
                case >= 0 and < 90:
                    labelSpaceY = 0;
                    labelSpaceX = -offsetX;
                    break;
                case >= 90 and <= 180:
                    labelSpaceY = offsetY;
                    labelSpaceX = 0;
                    break;
            }
        }

        for (var z = ChartStyle.Zmin; z <= ChartStyle.Zmax; z += ChartStyle.ZTickDistance)
        {
            var pt = new Point3D(_chartBoxCoordinate[2].X - labelSpaceX, _chartBoxCoordinate[2].Y + labelSpaceY, z);
            pt = Chart3DHelper.Normalize3D(pt, ChartStyle, TransformationMatrix);

            var labelText = !string.IsNullOrEmpty(ChartStyle.ZNumberFormat)
                ? z.ToString(ChartStyle.ZNumberFormat, ChartStyle.CultureInfo)
                : z.ToString(ChartStyle.CultureInfo);

            var x = (int)(pt.X); 
            var y = (int)(pt.Y);

            ChartCanvas.DrawText(labelText, x, y, font, paint, SKTextAlign.Right);
        }
    }

    private void AddYAxisTickLabels()
    {
        // Add y tick labels:
        var offsetX = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.16;
        var offsetY = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.16;
        var labelSpaceX = offsetX;
        var labelSpaceY = offsetY;

        var font = new SKFont
        {
            Size = ChartStyle.FontSize * ChartStyle.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        if (ChartStyle.Elevation >= 0)
        {
            if (ChartStyle.Azimuth is >= -180 and < 0)
            {
                labelSpaceX = -offsetX;
            }
        }
        else
        {
            if (ChartStyle is { Azimuth: >= 0 and < 180 })
            {
                labelSpaceX = -offsetX;
            }
        }

        for (var y = ChartStyle.Ymin; y <= ChartStyle.Ymax; y += ChartStyle.YTickDistance)
        {


            var labelText = !string.IsNullOrEmpty(ChartStyle.YNumberFormat)
                ? y.ToString(ChartStyle.YNumberFormat, ChartStyle.CultureInfo)
                : y.ToString(ChartStyle.CultureInfo);

            //font.MeasureText(ChartStyle.Copyright, out var rectLabel, paint);

            var pt = new Point3D(_chartBoxCoordinate[1].X + labelSpaceX, y - labelSpaceY, _chartBoxCoordinate[1].Z);
            pt = Chart3DHelper.Normalize3D(pt, ChartStyle, TransformationMatrix);

            var x = (int)(pt.X ); // 
            var y1 = (int)(pt.Y); //  

            ChartCanvas.DrawText(labelText, x, y1, font, paint, SKTextAlign.Right);
        }
    }

    private void AddXAxisTickLabels()
    {
        var offsetY = (ChartStyle.Ymax - ChartStyle.Ymin) * 0.2;
        var offsetX = (ChartStyle.Xmax - ChartStyle.Xmin) * 0.1;

        var font = new SKFont
        {
            Size = ChartStyle.FontSize * ChartStyle.AxisLabelFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartStyle.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartStyle.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        for (var x = ChartStyle.Xmin; x <= ChartStyle.Xmax; x += ChartStyle.XTickDistance)
        {
            var pt = new Point3D(x - offsetX, _chartBoxCoordinate[1].Y - offsetY, _chartBoxCoordinate[1].Z);
            pt = Chart3DHelper.Normalize3D(pt, ChartStyle, TransformationMatrix);

            var labelText = !string.IsNullOrEmpty(ChartStyle.XNumberFormat)
                ? x.ToString(ChartStyle.XNumberFormat, ChartStyle.CultureInfo)
                : x.ToString(ChartStyle.CultureInfo);

            ChartCanvas.DrawText(labelText, (int)pt.X, (int)pt.Y, font, paint, SKTextAlign.Left);
        }
    }

    /// <summary>
    /// Add the formatting for mesh elements
    /// </summary>
    /// <param name="currentZ">Current z value</param>
    public SKPaint FormatMeshElement(double currentZ)
    {
        // Fill
        var paint = GetBrushDependingOnValue(currentZ, ChartStyle.Zmin, ChartStyle.Zmax);

        //paint.Color = ChartStyle.BackgroundColor.ToSKColor();

        //paint.Color = GetBrushDependingOnValue(currentZ, ChartStyle.Zmin, ChartStyle.Zmax);


        return paint;


        //polygon.Fill = GetBrushDependingOnValue(currentZ, ChartStyle.Zmin, ChartStyle.Zmax);

        //// Stroke and pattern
        //if (ChartStyle.MeshLineWidth < 0.001 || ChartStyle.MeshLinePattern == TypoLinePatternEnum.None)
        //{
        //    _gridline.Stroke = TypoColors.Transparent.ToSolidBrush();
        //    _gridline.StrokeThickness = 0;
        //    return;
        //}

        //_gridline.Stroke = ChartStyle.MeshLineColor.ToSolidBrush();
        //_gridline.StrokeThickness = ChartStyle.MeshLineWidth;

        //switch (ChartStyle.MeshLinePattern)
        //{
        //    case TypoLinePatternEnum.Dash:
        //        _gridline.StrokeDashArray = [4, 3];
        //        break;
        //    case TypoLinePatternEnum.Dot:
        //        _gridline.StrokeDashArray = [1, 2];
        //        break;
        //    case TypoLinePatternEnum.DashDot:
        //        _gridline.StrokeDashArray = [4, 2, 1, 2];
        //        break;
        //    case TypoLinePatternEnum.Solid:
        //        break;
        //    default:
        //        throw new ArgumentOutOfRangeException();
        //}
    }

    #endregion
}