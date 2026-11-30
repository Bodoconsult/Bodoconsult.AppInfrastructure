// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.App.Wpf.Charting.Helpers;
using Bodoconsult.App.Wpf.Charting.Models;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Media.Media3D;
using System.Windows.Shapes;
using Bodoconsult.App.Wpf.Charting.Styling;

namespace Bodoconsult.App.Wpf.Charting.ChartBuilders;

/// <summary>
/// Builder for creating a surface chart with waterfall effect
/// </summary>
public class SurfaceWaterfallChartBuilder : BaseChartBuilder
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="chartStyle">Current chart style</param>
    /// <param name="canvas">Current canvas</param>
    public SurfaceWaterfallChartBuilder(ChartStyle3D chartStyle, Canvas canvas) : base(chartStyle, canvas)
    { }

    /// <summary>
    /// Adds the core elements to the chart
    /// </summary>
    public override void AddChartCore()
    {
        var ds = ChartStyle.DataSeries;

        ArgumentNullException.ThrowIfNull(Points);
        var pts = Points;
        var pt3 = new Point3D[pts.GetLength(0) + 2];
        var zValues = new double[pts.Length];
        var pta = new Point[pts.GetLength(0) + 2];
        ChartStyle.Zmin = ChartHelper.ZDataMin(pts);
        ChartStyle.Zmax = ChartHelper.ZDataMax(pts);

        for (var j = 0; j < pts.GetLength(1); j++)
        {
            var jj = j;
            if (ChartStyle.Elevation >= 0)
            {
                if (ChartStyle.Azimuth is >= -90 and < 90)
                {
                    jj = pts.GetLength(1) - 1 - j;
                }
            }
            else
            {
                jj = pts.GetLength(1) - 1 - j;
                if (ChartStyle.Azimuth is >= -90 and < 90)
                {
                    jj = j;
                }
            }
            for (var i = 0; i < pts.GetLength(0); i++)
            {
                pt3[i + 1] = pts[i, jj];

                if (i == 0)
                {
                    pt3[0] = new Point3D(pt3[i + 1].X, pt3[i + 1].Y, ChartStyle.Zmin);
                }
                if (i == pts.GetLength(0) - 1)
                {
                    pt3[pts.GetLength(0) + 1] = new Point3D(pt3[i + 1].X, pt3[i + 1].Y, ChartStyle.Zmin);
                }
            }
            var plg = new Polygon();
            for (var i = 0; i < pt3.Length; i++)
            {
                zValues[i] = pt3[i].Z;
                pt3[i] = ChartHelper.Normalize3D(pt3[i], ChartStyle, TransformationMatrix);
                pta[i] = new Point(pt3[i].X, pt3[i].Y);
                plg.Points.Add(new Point(pt3[i].X, pt3[i].Y));
            }
            plg.Stroke = Brushes.Transparent;
            plg.StrokeThickness = ds.LineThickness;
            plg.Fill = Brushes.White;
            ChartCanvas.Children.Add(plg);

            for (var i = 1; i < pt3.Length; i++)
            {
                var line = new Line
                {
                    Stroke = Brushes.Black,
                    StrokeThickness = ds.LineThickness
                };
                if (ChartStyle.IsColormap)
                {
                    line.Stroke = GetBrushDependingOnValue(i < pt3.Length - 1 ? zValues[i] : zValues[i - 1], ChartStyle.Zmin, ChartStyle.Zmax);
                }
                line.X1 = pta[i - 1].X;
                line.Y1 = pta[i - 1].Y;
                line.X2 = pta[i].X;
                line.Y2 = pta[i].Y;
                ChartCanvas.Children.Add(line);
            }
        }
    }
}