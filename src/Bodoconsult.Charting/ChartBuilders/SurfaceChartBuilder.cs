// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Extensions;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using SkiaSharp;

namespace Bodoconsult.Charting.ChartBuilders;

/// <summary>
/// Builder for surface charts
/// </summary>
public class SurfaceChartBuilder : BaseChart3DBuilder
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="chartStyle">Current chart style</param>
    /// <param name="canvas">Current canvas</param>
    public SurfaceChartBuilder(ChartStyle3D chartStyle, IBitmapService canvas) : base(chartStyle, canvas)
    { }

    /// <summary>
    /// Adds the core elements to the chart
    /// </summary>
    public override void AddChartCore()
    {
        var pts = (Point3D[,])Points.Clone();
        var length0 = pts.GetLength(0);
        var length1 = pts.GetLength(1);

        var pts1 = new Point3D[length0, length1];
        //double[,] zValues = new double[pts.GetLength(0), pts.GetLength(1)];
        ChartStyle.Zmin = Chart3DHelper.ZDataMin(pts);
        ChartStyle.Zmax = Chart3DHelper.ZDataMax(pts);

        for (var i = 0; i < length0; i++)
        {
            for (var j = 0; j < length1; j++)
            {
                //zValues[i, j] = pts[i, j].Z;
                pts1[i, j] = pts[i, j];
                pts[i, j] = Chart3DHelper.Normalize3D(pts[i, j], ChartStyle, TransformationMatrix);
            }
        }

        // Now draw the surface chart
        if (ChartStyle.UseInterpolation)
        {
            CreateSurfaceWithInterpolation(length0, length1, pts1, pts);
        }
        else
        {
            CreateSurfaceWithoutInterpolation(length0, length1, pts, pts1);
        }
    }

    private void CreateSurfaceWithInterpolation(int length0, int length1, Point3D[,] pts1, Point3D[,] pts)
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
                Interpolate(points, ChartStyle.Zmin, ChartStyle.Zmax);

                var path = new SKPath();
                path.AddPoly(new[] { new SKPoint((float)pts[ii, j].X, (float)pts[ii, j].Y), 
                    new SKPoint((float)pts[ii, j + 1].X, (float)pts[ii, j + 1].Y), 
                    new SKPoint((float)pts[ii + 1, j + 1].X, (float)pts[ii + 1, j + 1].Y), 
                    new SKPoint((float)pts[ii + 1, j].X, (float)pts[ii + 1, j].Y) });

                var paint = FormatMeshElement(pts1[ii, j].Z);

                ChartCanvas.DrawPath(path, paint);


                //var plg = new Polygon();
                //plg.Points.Add(new Point(pts[ii, j].X, pts[ii, j].Y));
                //plg.Points.Add(new Point(pts[ii, j + 1].X, pts[ii, j + 1].Y));
                //plg.Points.Add(new Point(pts[ii + 1, j + 1].X, pts[ii + 1, j + 1].Y));
                //plg.Points.Add(new Point(pts[ii + 1, j].X, pts[ii + 1, j].Y));

                //FormatMeshElement(plg, pts1[ii, j].Z);

                //ChartCanvas.Children.Add(plg);
            }
        }
    }

    private void CreateSurfaceWithoutInterpolation(int length0, int length1, Point3D[,] pts, Point3D[,] pts1)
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

                var path = new SKPath();
                path.AddPoly(new[] { new SKPoint((float)pts[ii, jj].X, (float)pts[ii, jj].Y),
                    new SKPoint((float)pts[ii, jj + 1].X, (float)pts[ii, jj + 1].Y),
                    new SKPoint((float)pts[ii + 1, jj + 1].X, (float)pts[ii + 1, jj + 1].Y),
                    new SKPoint((float)pts[ii + 1, jj].X, (float)pts[ii + 1, jj].Y) });

                var paint = FormatMeshElement(pts1[ii, jj].Z);

                ChartCanvas.DrawPath(path, paint);

                //var plg = new Polygon();
                //plg.Points.Add(new Point(pts[ii, jj].X, pts[ii, jj].Y));
                //plg.Points.Add(new Point(pts[ii, jj + 1].X, pts[ii, jj + 1].Y));
                //plg.Points.Add(new Point(pts[ii + 1, jj + 1].X, pts[ii + 1, jj + 1].Y));
                //plg.Points.Add(new Point(pts[ii + 1, jj].X, pts[ii + 1, jj].Y));

                //FormatMeshElement(plg, pts1[ii, jj].Z);

                //ChartCanvas.Children.Add(plg);
            }
        }
    }
}