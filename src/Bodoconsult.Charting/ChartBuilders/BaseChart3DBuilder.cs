// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.Helpers;
using Bodoconsult.Drawing.SkiaSharp.Extensions;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using SkiaSharp;

namespace Bodoconsult.Charting.ChartBuilders;

/// <summary>
/// Base class for creating a 3D chart in a WPF canvas
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="chartData">Current chart style</param>
/// <param name="canvas">Current canvas</param>
public abstract class BaseChart3DBuilder(IChart3DData chartData, IBitmapService canvas) : IChart3DBuilder
{
    private SKPaint[]? _colormapBrushes;

    /// <summary>
    /// Current transformation matrix
    /// </summary>
    protected Matrix3D TransformationMatrix;

    private TypoPoint3D[] _chartBoxCoordinate = [];

    private SKRect _chartArea;

    /// <summary>
    /// The points drawn in the chart
    /// </summary>
    protected TypoPoint3D[,] Points = new TypoPoint3D[0, 0];

    /// <summary>
    /// Chart style
    /// </summary>
    protected readonly IChart3DData ChartData = chartData;

    /// <summary>
    /// Brush used for color map
    /// </summary>
    public ColormapPaint Colormap { get; set; } = new();

    /// <summary>
    /// The current canvas to draw in
    /// </summary>
    public IBitmapService ChartCanvas { get; } = canvas;

    /// <summary>
    /// Create the surface chart
    /// </summary>
    public void CreateChart()
    {
        AdjustChartDataToRequestedSize();

        Points = (TypoPoint3D[,])ChartData.PointArray.Clone();

        if (!string.IsNullOrEmpty(ChartData.XNumberFormat) && string.IsNullOrEmpty(ChartData.ZNumberFormat))
        {
            ChartData.ZNumberFormat = ChartData.XNumberFormat;
        }

        var color = ChartData.PaperColor.ToSKColor();

        // New transparent bitmap
        ChartCanvas.NewBitmap(ChartData.Width, ChartData.Height, color);

        // Now draw outer elements of the chart
        color = ChartData.BackgroundColor.ToSKColor();

        if (ChartData.BackgroundSecondColor != TypoColors.Transparent && !ChartData.BackgroundColor.Equals(ChartData.BackgroundSecondColor))
        {
            var color2 = ChartData.BackgroundSecondColor.ToSKColor();
            ChartCanvas.DrawRoundedRectangleWithVerticalGradient(0, 0, ChartData.Width, ChartData.Height, color, color2, color, ChartData.ChartBorderCornerRadius, 1);
        }
        else
        {
            ChartCanvas.DrawRoundedRectangle(0, 0, ChartData.Width, ChartData.Height, color, color, ChartData.ChartBorderCornerRadius, 1);
        }

        // Get the transformation matrix for 3D to 2D
        TransformationMatrix = Chart3DHelper.AzimuthElevation(ChartData.Elevation, ChartData.Azimuth);

        // Now gte the chart box coordinates
        _chartBoxCoordinate = Chart3DHelper.GetCoordinatesOfChartBox(ChartData);

        // Now build the chart
        AddChartArea();
        AddTicks();
        AddGridlines();
        AddAxes();
        AddLabels();
        AddChartCore();
        AddColorBar(ChartData.Zmin, ChartData.Zmax);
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
        var ratio = (float)(1.0 + (ChartData.Width / 1024.0 - 1) * 0.92);

        //ChartStyle.LabelFontSize *= ratio;
        //ChartStyle.TitleFontSize *= ratio;
        //ChartStyle.TickFontSize *= ratio;
        //ChartStyle.CopyrightFontSize *= ratio;
        ChartData.ChartBorderWidth = (int)(ChartData.ChartBorderWidth * ratio);
        ChartData.GridlineWidth *= ratio;
        ChartData.AxisWidth *= ratio;
    }

    private void AddChartArea()
    {
        var marginX = ChartData.ChartBorderCornerRadius / (double)ChartData.Width;
        var marginY = ChartData.ChartBorderCornerRadius / (double)ChartData.Height;

        var realMarginX = (int)(marginX * ChartData.Width);
        var realMarginY = (int)(marginY * ChartData.Height);

        // Add Title if requested
        var top = realMarginX;

        // Shadow first if requested
        if (!ChartData.Title.Equals("No Title", StringComparison.OrdinalIgnoreCase))
        {
            var titleFontSize = Math.Round((double)ChartData.FontSize * ChartData.TitleFontSizeDelta, 0);

            var font = new SKFont
            {
                Size = (float)titleFontSize,
                Typeface = SKTypeface.FromFamilyName(ChartData.TitleFontName),
                Embolden = true
            };

            using SKPaint paint = new();
            paint.Color = ChartData.TitleColor.ToSKColor();
            paint.IsAntialias = true;

            font.MeasureText(ChartData.Copyright, out var rectTitle, paint);

            top = (int)(1.5 * realMarginY);

            if (ChartData.TitleShadow)
            {
                var offset = (int)(0.1 * titleFontSize);
                ChartCanvas.DrawText(ChartData.Title, ChartData.Width / 2 + offset, top + offset, font, SKColors.Gray, SKTextAlign.Center);
            }

            // Now write the title
            ChartCanvas.DrawText(ChartData.Title, ChartData.Width / 2, top, font, ChartData.TitleColor.ToSKColor(), SKTextAlign.Center);

            top = (int)(realMarginY + rectTitle.Height);
        }

        // Chart area
        var bottom = ChartData.Height - realMarginY;
        var right = ChartData.Width - realMarginX;

        _chartArea = new SKRect(realMarginX, top, right, bottom);

        var color = ChartData.ChartBackgroundColor.ToSKColor();

        if (ChartData.ChartBackgroundSecondColor != TypoColors.Transparent && !ChartData.ChartBackgroundColor.Equals(ChartData.ChartBackgroundSecondColor))
        {
            ChartCanvas.DrawRectangle(_chartArea, color, color, 1);
        }
        else
        {
            var color2 = ChartData.ChartBackgroundSecondColor.ToSKColor();
            ChartCanvas.DrawRectangleWithVerticalGradient(_chartArea, color, color2, color);
        }

        // Copyright
        AddCopyright(right, bottom);
    }

    private void AddCopyright(double right, double bottom)
    {
        if (string.IsNullOrEmpty(ChartData.Copyright))
        {
            return;
        }

        var font = new SKFont
        {
            Size = ChartData.CopyrightFontSizeDelta * ChartData.FontSize,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName)
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        font.MeasureText(ChartData.Copyright, out var rect, paint);

        var left = right - rect.Width * 1.05;
        var top = bottom - rect.Height * 1.5;

        ChartCanvas.DrawText(ChartData.Copyright, new SKRect((float)left, (float)top, (float)right, (float)bottom), font, paint, SKTextAlign.Left);
    }

    /// <summary>
    /// Create a color bar for the chart
    /// </summary>
    /// <param name="zmin">Minimum z value</param>
    /// <param name="zmax">Maximum z value</param>
    public void AddColorBar(double zmin, double zmax)
    {
        if (!ChartData.IsColormap)
        {
            return;
        }

        var x = 18 * ChartData.Width / 20;
        var y = ChartData.Height / 10;
        var width = ChartData.Width / 40;
        var height = 8 * ChartData.Height / 10;
        var pts = new TypoPoint3D[64];
        var dz = (zmax - zmin) / 63;

        // Create the color bar:
        for (var i = 0; i < 64; i++)
        {
            pts[i] = new TypoPoint3D(x, y, zmin + i * dz);
        }
        for (var i = 0; i < 63; i++)
        {
            var y1 = y + height - (pts[i].Z - zmin) * height / (zmax - zmin);
            var y2 = y + height - (pts[i + 1].Z - zmin) * height / (zmax - zmin);

            var path = new SKPath();
            path.AddPoly([ new SKPoint(x, (float)y2),
                new SKPoint((float)x + width, (float)y2),
                new SKPoint((float)x + width, (float)y1),
                new SKPoint(x, (float)y1) ]);

            var paint = FillMeshElement(pts[i].Z);
            ChartCanvas.DrawPath(path, paint);
        }

        using var rectPaint = new SKPaint();
        rectPaint.Style = SKPaintStyle.Fill;
        rectPaint.Color = SKColors.Transparent;

        ChartCanvas.DrawRectangle(new SKRect((float)x - 1, (float)y - 1, (float)x + width, (float)y + height), rectPaint, SKColors.Black, (int)ChartData.AxisWidth);

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint tickPaint = new();
        tickPaint.Color = ChartData.TitleColor.ToSKColor();
        tickPaint.IsAntialias = true;

        font.MeasureText("A", out var tickSize, tickPaint);

        // Add ticks and labels to the color bar:
        var tickLength = 0.15 * width;
        for (var z = zmin; z <= zmax; z += (zmax - zmin) / 6)
        {
            var yy = y + height - (z - zmin) * height / (zmax - zmin);
            AddTickLine(new Point(x, yy), new Point(x + tickLength, yy));
            AddTickLine(new Point(x + width, yy), new Point(x + width - tickLength, yy));

            ChartCanvas.DrawText(Math.Round(z, 2).ToString(ChartData.CultureInfo), x + 3 * width, (int)(yy + tickSize.Height), font, tickPaint, SKTextAlign.Right);
        }
    }

    /// <summary>
    /// Add a tick line to the axis
    /// </summary>
    /// <param name="pt1"></param>
    /// <param name="pt2"></param>
    public void AddTickLine(Point pt1, Point pt2)
    {
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, ChartData.AxisLineColor.ToSKColor(), 2 * ChartData.AxisWidth);
    }

    /// <summary>
    /// Get the paint depending on the color map
    /// </summary>
    /// <param name="z">Current z value</param>
    /// <param name="zmin">Minimum z value</param>
    /// <param name="zmax">Maximum z value</param>
    /// <returns>Colormap paint</returns>
    public SKPaint GetPaintDependingOnValue(double z, double zmin, double zmax)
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
    /// Interpolate the points
    /// </summary>
    /// <param name="pta">Array with points to find interpolated points for</param>
    protected void Interpolate(TypoPoint3D[] pta)
    {
        var npoints = ChartData.NumberOfInterpolations;
        var pts = new TypoPoint3D[npoints + 1, npoints + 1];
        var pts1 = new TypoPoint3D[npoints + 1, npoints + 1];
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
                pts[i, j] = new TypoPoint3D(x, y, c);
                pts1[i, j] = new TypoPoint3D(x, y, c);
                pts[i, j] = Chart3DHelper.Normalize3D(pts[i, j], ChartData, TransformationMatrix);
            }
        }

        for (var i = 0; i < npoints; i++)
        {
            for (var j = 0; j < npoints; j++)
            {
                var path = new SKPath();
                path.AddPoly([ new SKPoint((float)pts[i, j].X, (float)pts[i, j].Y),
                    new SKPoint((float)pts[i + 1, j].X, (float)pts[i + 1, j].Y),
                    new SKPoint((float)pts[i + 1, j + 1].X, (float)pts[i + 1, j + 1].Y),
                    new SKPoint((float)pts[i, j + 1].X, (float)pts[i, j + 1].Y) ]);

                var paint = FillMeshElement(pts1[i, j].Z);
                ChartCanvas.DrawPath(path, paint);
            }
        }
    }

    #region Axis relevante methods

    /// <summary>
    /// Add the pattern to a gridline
    /// </summary>
    /// <param name="paint"></param>
    /// <param name="lineWidth"></param>
    /// <param name="linePattern"></param>
    protected void AddLinePattern(SKPaint paint, double lineWidth, TypoLinePatternEnum linePattern)
    {
        paint.IsAntialias = true;
        
        if (lineWidth < 0.001 || linePattern == TypoLinePatternEnum.None)
        {
            paint.StrokeWidth=0;
            paint.Color = TypoColors.Transparent.ToSKColor();
            return;
        }

        paint.StrokeWidth = (int)lineWidth;
        paint.Color = ChartData.GridLineColor.ToSKColor();

        switch (linePattern)
        {
            case TypoLinePatternEnum.Dash:
                paint.PathEffect = SKPathEffect.CreateDash([4, 3], 0);
                break;
            case TypoLinePatternEnum.Dot:
                paint.PathEffect = SKPathEffect.CreateDash([1, 2], 0);
                break;
            case TypoLinePatternEnum.DashDot:
                paint.PathEffect = SKPathEffect.CreateDash([4, 2, 1, 2], 0);
                break;
            case TypoLinePatternEnum.Solid:
                break;
            default:
                throw new ArgumentOutOfRangeException(nameof(linePattern));
        }
    }

    #endregion

    #region Axes handling

    private void AddAxes()
    {
        var pts = Chart3DHelper.GetCoordinatesOfChartBox(ChartData);
        for (var i = 0; i < pts.Length; i++)
        {
            pts[i] = Chart3DHelper.Normalize3D(pts[i], ChartData, TransformationMatrix);
        }
        DrawAxisLine(pts[0], pts[1]);
        DrawAxisLine(pts[1], pts[2]);
        DrawAxisLine(pts[2], pts[3]);
    }

    private void DrawAxisLine(TypoPoint3D pt1, TypoPoint3D pt2)
    {
        var paint = new SKPaint();
        AddLinePattern(paint, ChartData.AxisWidth, ChartData.AxisPattern);
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, paint);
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
        var xoffset = (ChartData.Xmax - ChartData.Xmin) * 0.05;
        var yoffset = (ChartData.Ymax - ChartData.Ymin) * 0.05;

        var xticklength = xoffset;
        var yticklength = yoffset;

        if (ChartData.Elevation >= 0)
        {
            switch (ChartData.Azimuth)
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
            switch (ChartData.Azimuth)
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

        var pta = new TypoPoint3D[2];
        for (var z = ChartData.Zmin; z <= ChartData.Zmax; z += ChartData.ZTickDistance)
        {
            var coord = _chartBoxCoordinate[2];
            pta[0] = new TypoPoint3D(coord.X, coord.Y, z);
            pta[1] = new TypoPoint3D(coord.X - xticklength, coord.Y - yticklength, z);
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
            }
            AddTickLine(pta[0], pta[1]);
        }
    }

    private void AddYAxisTicks()
    {
        var offset = (ChartData.Xmax - ChartData.Xmin) * 0.05;
        var ticklength = offset;

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -180 and < 0)
            {
                ticklength = -offset;
            }
        }
        else
        {
            if (ChartData is { Azimuth: >= 0 and < 180 })
            {
                ticklength = -offset;
            }
        }

        var pta = new TypoPoint3D[2];
        for (var y = ChartData.Ymin; y <= ChartData.Ymax; y += ChartData.YTickDistance)
        {
            var coord = _chartBoxCoordinate[1];

            pta[0] = new TypoPoint3D(coord.X + ticklength, y, coord.Z);
            pta[1] = new TypoPoint3D(coord.X, y, coord.Z);
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
            }
            AddTickLine(pta[0], pta[1]);
        }
    }

    private void AddXAxisTicks()
    {
        var pta = new TypoPoint3D[2];

        // Add x ticks:
        var offset = (ChartData.Ymax - ChartData.Ymin) * 0.05;
        var ticklength = offset;

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -90 and < 90)
            {
                ticklength = -offset;
            }
        }
        else
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 90 and <= 180)
            {
                ticklength = -(ChartData.Ymax - ChartData.Ymin) / 30;
            }
        }

        for (var x = ChartData.Xmin; x <= ChartData.Xmax; x += ChartData.XTickDistance)
        {
            var coord = _chartBoxCoordinate[1];
            pta[0] = new TypoPoint3D(x, coord.Y + ticklength, coord.Z);
            pta[1] = new TypoPoint3D(x, coord.Y, coord.Z);
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
            }
            AddTickLine(pta[0], pta[1]);
        }
    }

    private void AddTickLine(TypoPoint3D pt1, TypoPoint3D pt2)
    {
        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, ChartData.AxisLineColor.ToSKColor(), ChartData.AxisWidth);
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
        if (!ChartData.IsZGrid)
        {
            return;
        }
        var pta = new TypoPoint3D[3];
        for (var z = ChartData.Zmin; z <= ChartData.Zmax; z += ChartData.ZTickDistance)
        {
            //_chartBoxCoordinate = CoordinatesOfChartBox();
            pta[0] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, z);
            if (ChartData.Elevation >= 0)
            {
                if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, z);
                }
                else
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[1].Y, z);
                }
            }
            else
            {
                if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, z);
                }
                else
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, z);
                }
            }
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
            }
            DrawGridline(pta[0], pta[1]);
            DrawGridline(pta[1], pta[2]);
        }
    }

    private void DrawYAxisGridLines()
    {
        var pta = new TypoPoint3D[3];

        if (!ChartData.IsYGrid)
        {
            return;
        }

        for (var y = ChartData.Ymin; y <= ChartData.Ymax; y += ChartData.YTickDistance)
        {
            pta[0] = new TypoPoint3D(_chartBoxCoordinate[1].X, y, _chartBoxCoordinate[1].Z);
            if (ChartData.Elevation >= 0)
            {
                if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[3].Z);
                }
            }
            else
            {
                if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(_chartBoxCoordinate[2].X, y, _chartBoxCoordinate[3].Z);
                }
            }
            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
            }
            DrawGridline(pta[0], pta[1]);
            DrawGridline(pta[1], pta[2]);
        }
    }

    private void DrawXAxisGridLines()
    {
        if (!ChartData.IsXGrid)
        {
            return;
        }

        var pta = new TypoPoint3D[4];

        for (var x = ChartData.Xmin; x <= ChartData.Xmax; x += ChartData.XTickDistance)
        {
            pta[0] = new TypoPoint3D(x, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
            if (ChartData.Elevation >= 0)
            {
                if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new TypoPoint3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new TypoPoint3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new TypoPoint3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new TypoPoint3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                }
            }
            else
            {
                if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
                {
                    pta[1] = new TypoPoint3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new TypoPoint3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                }
                else
                {
                    pta[1] = new TypoPoint3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                    pta[2] = new TypoPoint3D(x, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                    pta[3] = new TypoPoint3D(x, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                }
            }

            for (var i = 0; i < pta.Length; i++)
            {
                pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
            }

            DrawGridline(pta[0], pta[1]);
            DrawGridline(pta[1], pta[2]);
        }
    }

    private void DrawBackgroundForXAxisGrid()
    {
        double yBack;
        var pta = new TypoPoint3D[4];

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                yBack = ChartData.Ymin;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
            }
            else
            {
                yBack = ChartData.Ymax;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
            }
        }
        else
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                yBack = ChartData.Ymax;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
            }
            else
            {
                yBack = ChartData.Ymin;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[1].X, yBack, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[2].X, yBack, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[0].X, yBack, _chartBoxCoordinate[3].Z);
            }
        }
        for (var i = 0; i < pta.Length; i++)
        {
            pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
        }

        DrawBackgroundForGridLines(pta[0], pta[1], pta[2], pta[3]);
    }

    private void DrawBackgroundForYAxisGrid()
    {
        double xBack;
        var pta = new TypoPoint3D[4];

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                xBack = ChartData.Xmax;
                pta[0] = new TypoPoint3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
            }
            else
            {
                xBack = ChartData.Xmax;
                pta[0] = new TypoPoint3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
            }
        }
        else
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                xBack = ChartData.Xmin;
                pta[0] = new TypoPoint3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
            }
            else
            {
                xBack = ChartData.Xmin;
                pta[0] = new TypoPoint3D(xBack, _chartBoxCoordinate[1].Y, _chartBoxCoordinate[1].Z);
                pta[1] = new TypoPoint3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[1].Z);
                pta[2] = new TypoPoint3D(xBack, _chartBoxCoordinate[0].Y, _chartBoxCoordinate[3].Z);
                pta[3] = new TypoPoint3D(xBack, _chartBoxCoordinate[2].Y, _chartBoxCoordinate[3].Z);
            }
        }
        for (var i = 0; i < pta.Length; i++)
        {
            pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
        }

        DrawBackgroundForGridLines(pta[0], pta[1], pta[2], pta[3]);
    }

    private void DrawBackgroundForZAxisGrid()
    {
        double zBack;
        var pta = new TypoPoint3D[4];

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                zBack = ChartData.Zmin;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, zBack);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, zBack);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[1].X, _chartBoxCoordinate[3].Y, zBack);
            }
            else
            {
                zBack = ChartData.Zmin;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, zBack);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[1].Y, zBack);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[3].X, _chartBoxCoordinate[1].Y, zBack);
            }
        }
        else
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 0 and < 90)
            {
                zBack = ChartData.Zmin;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[2].Y, zBack);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, zBack);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[1].X, _chartBoxCoordinate[0].Y, zBack);
            }
            else
            {
                zBack = ChartData.Zmin;
                pta[0] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, zBack);
                pta[1] = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[0].Y, zBack);
                pta[2] = new TypoPoint3D(_chartBoxCoordinate[0].X, _chartBoxCoordinate[0].Y, zBack);
                pta[3] = new TypoPoint3D(_chartBoxCoordinate[1].X, _chartBoxCoordinate[3].Y, zBack);
            }
        }
        for (var i = 0; i < pta.Length; i++)
        {
            pta[i] = Chart3DHelper.Normalize3D(pta[i], ChartData, TransformationMatrix);
        }

        DrawBackgroundForGridLines(pta[0], pta[1], pta[2], pta[3]);
    }

    private void DrawBackgroundForGridLines(TypoPoint3D point1, TypoPoint3D point2, TypoPoint3D point3, TypoPoint3D point4)
    {
        using SKPaint paint = new();
        paint.Color = ChartData.BackgroundColor.ToSKColor();
        paint.IsAntialias = true;
        paint.Style = SKPaintStyle.Fill;

        var path = new SKPath();
        path.AddPoly([
            new SKPoint((float)point1.X, (float)point1.Y),
            new SKPoint((float)point2.X, (float)point2.Y),
            new SKPoint((float)point3.X, (float)point3.Y),
            new SKPoint((float)point4.X, (float)point4.Y)
        ]);

        ChartCanvas.DrawPath(path, paint);
    }

    private void DrawGridline(TypoPoint3D pt1, TypoPoint3D pt2)
    {
        var paint = new SKPaint();

        AddLinePattern(paint, ChartData.GridlineWidth, ChartData.GridlinePattern);

        ChartCanvas.DrawLine((int)pt1.X, (int)pt1.Y, (int)pt2.X, (int)pt2.Y, paint);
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

        var offsetX = (ChartData.Xmax - ChartData.Xmin) * 0.4;
        var labelSpaceX = 1.3f * offsetX;

        var offsetY = (ChartData.Ymax - ChartData.Ymin) * 0.3;
        var labelSpaceY = -offsetY;

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        // Find the longest label
        for (var z = ChartData.Zmin; z < ChartData.Zmax; z += ChartData.ZTickDistance)
        {
            font.MeasureText(z.ToString(ChartData.ZNumberFormat, ChartData.CultureInfo), out var bounds);
            if (zticklength < bounds.Width)
            {
                zticklength = bounds.Width;
            }
        }

        var zlength = -zticklength;
        if (ChartData.Elevation >= 0)
        {
            switch (ChartData.Azimuth)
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
            switch (ChartData.Azimuth)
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

        var pt = new TypoPoint3D(_chartBoxCoordinate[2].X, _chartBoxCoordinate[2].Y, (ChartData.Zmin + ChartData.Zmax) / 2 + labelSpaceY);
        pt = Chart3DHelper.Normalize3D(pt, ChartData, TransformationMatrix);

        var x = (int)(pt.X - zlength * 1.5);
        var y = (int)pt.Y;

        ChartCanvas.DrawTextRotated(ChartData.ZLabel, x, y, font, paint, SKTextAlign.Center, 270);
    }

    private void AddYAxisLabel()
    {
        var pta = new TypoPoint3D[2];

        var offset = (ChartData.Xmax - ChartData.Xmin) * 0.25;
        var labelSpace = offset;

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -180 and < 0)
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
            if (ChartData.Azimuth is >= 0 and < 180)
            {
                labelSpace = -offset;
            }
            //if (ChartStyle.Azimuth is >= -90 and <= 90)
            //{
            //    yc = offset1;
            //}
        }
        pta[0] = new TypoPoint3D(_chartBoxCoordinate[1].X + labelSpace, ChartData.Ymin, _chartBoxCoordinate[1].Z);


        pta[1] = new TypoPoint3D(_chartBoxCoordinate[1].X + labelSpace, ChartData.Ymin + (ChartData.Ymax - ChartData.Ymin) / 2, _chartBoxCoordinate[1].Z);
        pta[0] = Chart3DHelper.Normalize3D(pta[0], ChartData, TransformationMatrix);
        pta[1] = Chart3DHelper.Normalize3D(pta[1], ChartData, TransformationMatrix);

        var theta = Math.Atan((pta[1].Y - pta[0].Y) / (pta[1].X - pta[0].X));
        theta = theta * 180 / Math.PI;

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        font.MeasureText(ChartData.Copyright, out var rectLabel, paint);

        var x = (int)pta[1].X; //  - rectLabel.Width * Math.Cos(theta)
        var y = (int)pta[1].Y; //  - rectLabel.Height * Math.Sin(theta)

        ChartCanvas.DrawTextRotated(ChartData.YLabel, x, y, font, paint, SKTextAlign.Center, theta);
    }

    private void AddXAxisLabel()
    {
        var offset = (ChartData.Ymax - ChartData.Ymin) * 0.45;
        var labelSpace = offset;
        var offset1 = (ChartData.Xmax - ChartData.Xmin) * 0.25;
        var xc = offset1;
        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -90 and < 90)
            {
                labelSpace = -offset;
            }
            if (ChartData.Azimuth is >= 0 and <= 180)
            {
                xc = -offset1;
            }
        }
        else
        {
            if (ChartData.Azimuth is >= -180 and < -90 or >= 90 and <= 180)
            {
                labelSpace = -offset;
            }
            if (ChartData.Azimuth is >= -180 and <= 0)
            {
                xc = -offset1;
            }
        }
        var pta = new TypoPoint3D[2];
        pta[0] = new TypoPoint3D(ChartData.Xmin, _chartBoxCoordinate[1].Y + labelSpace, _chartBoxCoordinate[1].Z);
        pta[1] = new TypoPoint3D((ChartData.Xmin + ChartData.Xmax) / 2 - xc, _chartBoxCoordinate[1].Y + labelSpace, _chartBoxCoordinate[1].Z);
        pta[0] = Chart3DHelper.Normalize3D(pta[0], ChartData, TransformationMatrix);
        pta[1] = Chart3DHelper.Normalize3D(pta[1], ChartData, TransformationMatrix);
        var theta = Math.Atan((pta[1].Y - pta[0].Y) / (pta[1].X - pta[0].X));
        theta = theta * 180 / Math.PI;

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        font.MeasureText(ChartData.Copyright, out var rectLabel, paint);

        var x = (int)pta[1].X; 
        var y = (int)pta[1].Y;

        ChartCanvas.DrawTextRotated(ChartData.XLabel, x, y, font, paint, SKTextAlign.Center, theta);
    }

    private void AddZAxisTickLabels()
    {
        var offsetX = (ChartData.Xmax - ChartData.Xmin) * 0.11;
        var offsetY = (ChartData.Ymax - ChartData.Ymin) * 0.05;
        var labelSpaceX = offsetX;
        var labelSpaceY = offsetY;

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        if (ChartData.Elevation >= 0)
        {
            switch (ChartData.Azimuth)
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
            switch (ChartData.Azimuth)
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

        for (var z = ChartData.Zmin; z <= ChartData.Zmax; z += ChartData.ZTickDistance)
        {
            var pt = new TypoPoint3D(_chartBoxCoordinate[2].X - labelSpaceX, _chartBoxCoordinate[2].Y + labelSpaceY, z);
            pt = Chart3DHelper.Normalize3D(pt, ChartData, TransformationMatrix);

            var labelText = !string.IsNullOrEmpty(ChartData.ZNumberFormat)
                ? z.ToString(ChartData.ZNumberFormat, ChartData.CultureInfo)
                : z.ToString(ChartData.CultureInfo);

            var x = (int)pt.X;
            var y = (int)pt.Y;

            ChartCanvas.DrawText(labelText, x, y, font, paint, SKTextAlign.Right);
        }
    }

    private void AddYAxisTickLabels()
    {
        var offsetX = (ChartData.Xmax - ChartData.Xmin) * 0.16;
        var offsetY = (ChartData.Ymax - ChartData.Ymin) * 0.16;
        var labelSpaceX = offsetX;
        var labelSpaceY = offsetY;

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisTitleFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        if (ChartData.Elevation >= 0)
        {
            if (ChartData.Azimuth is >= -180 and < 0)
            {
                labelSpaceX = -offsetX;
            }
        }
        else
        {
            if (ChartData is { Azimuth: >= 0 and < 180 })
            {
                labelSpaceX = -offsetX;
            }
        }

        for (var y = ChartData.Ymin; y <= ChartData.Ymax; y += ChartData.YTickDistance)
        {
            var labelText = !string.IsNullOrEmpty(ChartData.YNumberFormat)
                ? y.ToString(ChartData.YNumberFormat, ChartData.CultureInfo)
                : y.ToString(ChartData.CultureInfo);

            var pt = new TypoPoint3D(_chartBoxCoordinate[1].X + labelSpaceX, y - labelSpaceY, _chartBoxCoordinate[1].Z);
            pt = Chart3DHelper.Normalize3D(pt, ChartData, TransformationMatrix);

            var x = (int)pt.X; // 
            var y1 = (int)pt.Y; //  

            ChartCanvas.DrawText(labelText, x, y1, font, paint, SKTextAlign.Right);
        }
    }

    private void AddXAxisTickLabels()
    {
        var offsetY = (ChartData.Ymax - ChartData.Ymin) * 0.2;
        var offsetX = (ChartData.Xmax - ChartData.Xmin) * 0.1;

        var font = new SKFont
        {
            Size = ChartData.FontSize * ChartData.AxisLabelFontSizeDelta,
            Typeface = SKTypeface.FromFamilyName(ChartData.FontName),
            Embolden = true
        };

        using SKPaint paint = new();
        paint.Color = ChartData.TitleColor.ToSKColor();
        paint.IsAntialias = true;

        for (var x = ChartData.Xmin; x <= ChartData.Xmax; x += ChartData.XTickDistance)
        {
            var pt = new TypoPoint3D(x - offsetX, _chartBoxCoordinate[1].Y - offsetY, _chartBoxCoordinate[1].Z);
            pt = Chart3DHelper.Normalize3D(pt, ChartData, TransformationMatrix);

            var labelText = !string.IsNullOrEmpty(ChartData.XNumberFormat)
                ? x.ToString(ChartData.XNumberFormat, ChartData.CultureInfo)
                : x.ToString(ChartData.CultureInfo);

            ChartCanvas.DrawText(labelText, (int)pt.X, (int)pt.Y, font, paint, SKTextAlign.Left);
        }
    }

    /// <summary>
    /// Add the formatting for mesh elements
    /// </summary>
    /// <param name="currentZ">Current z value</param>
    public SKPaint FillMeshElement(double currentZ)
    {
        // Fill
        var paint = GetPaintDependingOnValue(currentZ, ChartData.Zmin, ChartData.Zmax);
        return paint;
    }

    /// <summary>
    /// Add the formatting for mesh elements
    /// </summary>
    public SKPaint StrokeMeshElement()
    {
        // Stroke
        var paint = new SKPaint();
        AddLinePattern(paint, ChartData.MeshLineWidth, ChartData.MeshLinePattern);
        return paint;
    }

    #endregion
}