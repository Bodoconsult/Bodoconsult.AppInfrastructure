// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using Bodoconsult.App.Wpf.Charting.Helpers;
using Bodoconsult.App.Wpf.Charting.Models;
using Bodoconsult.App.Wpf.Charting.Styling;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Media.Media3D;
using System.Windows.Shapes;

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
        var pts = (Point3D[,])Points.Clone();
        var length0 = pts.GetLength(0);
        var length1 = pts.GetLength(1);

        var pts1 = new Point3D[length0, length1];
        //double[,] zValues = new double[pts.GetLength(0), pts.GetLength(1)];
        ChartStyle.Zmin = ChartHelper.ZDataMin(pts);
        ChartStyle.Zmax = ChartHelper.ZDataMax(pts);

        for (var i = 0; i < length0; i++)
        {
            for (var j = 0; j < length1; j++)
            {
                //zValues[i, j] = pts[i, j].Z;
                pts1[i, j] = pts[i, j];
                pts[i, j] = ChartHelper.Normalize3D(pts[i, j], ChartStyle, TransformationMatrix);
            }
        }

        // Now draw the surface chart
        if (ChartStyle.UseInterpolation)
        {
            CreateSurfaceWithInterpolation(length0, length1, pts1, ChartStyle.Zmin, ChartStyle.Zmax, ds, pts);
        }
        else
        {
            CreateSurfaceWithoutInterpolation(length0, length1, pts, ds, pts1, ChartStyle.Zmin, ChartStyle.Zmax);
        }
    }

    private void CreateSurfaceWithInterpolation(int length0, int length1, Point3D[,] pts1, double zmin, double zmax, DataSeries ds, Point3D[,] pts)
    {
        for (var i = 0; i < length0 - 1; i++)
        {
            int ii;
            if (ChartStyle.Elevation >= 0)
            {
                ii = i;
                if (ChartStyle.Azimuth is >= -180 and < 0)
                {
                    ii = length0 - 2 - i;
                }
            }
            else
            {
                ii = length0 - 2 - i;
                if (ChartStyle.Azimuth is >= -180 and < 0)
                {
                    ii = i;
                }
            }
            for (var j = 0; j < length1 - 1; j++)
            {
                //var jj = j;
                //if (_chartStyle.Elevation < 0)
                //{
                //    jj = pts.GetLength(1) - 2 - j;
                //}

                var points = new Point3D[4];
                points[0] = pts1[ii, j];
                points[1] = pts1[ii, j + 1];
                points[2] = pts1[ii + 1, j + 1];
                points[3] = pts1[ii + 1, j];
                Interpolate(points, zmin, zmax);
                var plg = new Polygon { Stroke = ds.LineColor };
                plg.Points.Add(new Point(pts[ii, j].X, pts[ii, j].Y));
                plg.Points.Add(new Point(pts[ii, j + 1].X, pts[ii, j + 1].Y));
                plg.Points.Add(new Point(pts[ii + 1, j + 1].X, pts[ii + 1, j + 1].Y));
                plg.Points.Add(new Point(pts[ii + 1, j].X, pts[ii + 1, j].Y));

                plg.StrokeThickness = ds.LineThickness;
                plg.Stroke = ds.LineColor;
                plg.Fill = GetBrushDependingOnValue(pts1[ii, j].Z, ChartStyle.Zmin, ChartStyle.Zmax);

                ChartCanvas.Children.Add(plg);
            }
        }
    }

    private void CreateSurfaceWithoutInterpolation(int length0, int length1, Point3D[,] pts, DataSeries ds, Point3D[,] pts1, double zmin, double zmax)
    {
        for (var i = 0; i < length0 - 1; i++)
        {
            int ii;
            if (ChartStyle.Elevation >= 0)
            {
                ii = i;
                if (ChartStyle.Azimuth is >= -180 and < 0)
                {
                    ii = length0 - 2 - i;
                }
            }
            else
            {
                ii = length0 - 2 - i;
                if (ChartStyle.Azimuth is >= -180 and < 0)
                {
                    ii = i;
                }
            }
            for (var j = 0; j < length1 - 1; j++)
            {
                var jj = j;
                if (ChartStyle.Elevation < 0)
                {
                    jj = length1 - 2 - j;
                }
                var plg = new Polygon();
                plg.Points.Add(new Point(pts[ii, jj].X, pts[ii, jj].Y));
                plg.Points.Add(new Point(pts[ii, jj + 1].X, pts[ii, jj + 1].Y));
                plg.Points.Add(new Point(pts[ii + 1, jj + 1].X, pts[ii + 1, jj + 1].Y));
                plg.Points.Add(new Point(pts[ii + 1, jj].X, pts[ii + 1, jj].Y));

                plg.StrokeThickness = ds.LineThickness;
                plg.Stroke = ds.LineColor;
                plg.Fill = GetBrushDependingOnValue(pts1[ii, jj].Z, ChartStyle.Zmin, ChartStyle.Zmax);
                ChartCanvas.Children.Add(plg);
            }
        }
    }

    ///// <summary>
    ///// Adds the core elements to the chart
    ///// </summary>
    //public override void AddChartCore1()
    //{
    //    var ds = ChartStyle.DataSeries;

    //    ArgumentNullException.ThrowIfNull(Points);
    //    var pts = Points;
    //    var pt3 = new Point3D[pts.GetLength(0) + 2];
    //    var zValues = new double[pts.Length];
    //    var pta = new Point[pts.GetLength(0) + 2];
    //    ChartStyle.Zmin = ChartHelper.ZDataMin(pts);
    //    ChartStyle.Zmax = ChartHelper.ZDataMax(pts);

    //    for (var j = 0; j < pts.GetLength(1); j++)
    //    {
    //        var jj = j;
    //        if (ChartStyle.Elevation >= 0)
    //        {
    //            if (ChartStyle.Azimuth is >= -90 and < 90)
    //            {
    //                jj = pts.GetLength(1) - 1 - j;
    //            }
    //        }
    //        else
    //        {
    //            jj = pts.GetLength(1) - 1 - j;
    //            if (ChartStyle.Azimuth is >= -90 and < 90)
    //            {
    //                jj = j;
    //            }
    //        }
    //        for (var i = 0; i < pts.GetLength(0); i++)
    //        {
    //            pt3[i + 1] = pts[i, jj];

    //            if (i == 0)
    //            {
    //                pt3[0] = new Point3D(pt3[i + 1].X, pt3[i + 1].Y, ChartStyle.Zmin);
    //            }
    //            if (i == pts.GetLength(0) - 1)
    //            {
    //                pt3[pts.GetLength(0) + 1] = new Point3D(pt3[i + 1].X, pt3[i + 1].Y, ChartStyle.Zmin);
    //            }
    //        }
    //        var plg = new Polygon();
    //        for (var i = 0; i < pt3.Length; i++)
    //        {
    //            zValues[i] = pt3[i].Z;
    //            pt3[i] = ChartHelper.Normalize3D(pt3[i], ChartStyle, TransformationMatrix);
    //            pta[i] = new Point(pt3[i].X, pt3[i].Y);
    //            plg.Points.Add(new Point(pt3[i].X, pt3[i].Y));
    //        }
    //        plg.Stroke = Brushes.Transparent;
    //        plg.StrokeThickness = ds.LineThickness;
    //        plg.Fill = Brushes.White;
    //        ChartCanvas.Children.Add(plg);

    //        for (var i = 1; i < pt3.Length; i++)
    //        {
    //            var line = new Line
    //            {
    //                Stroke = Brushes.Black,
    //                StrokeThickness = ds.LineThickness
    //            };
    //            if (ChartStyle.IsColormap)
    //            {
    //                line.Stroke = GetBrushDependingOnValue(i < pt3.Length - 1 ? zValues[i] : zValues[i - 1], ChartStyle.Zmin, ChartStyle.Zmax);
    //            }
    //            line.X1 = pta[i - 1].X;
    //            line.Y1 = pta[i - 1].Y;
    //            line.X2 = pta[i].X;
    //            line.Y2 = pta[i].Y;
    //            ChartCanvas.Children.Add(line);
    //        }
    //    }
    //}
}