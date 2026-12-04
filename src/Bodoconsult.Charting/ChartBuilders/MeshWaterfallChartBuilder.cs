// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using SkiaSharp;

namespace Bodoconsult.Charting.ChartBuilders;

/// <summary>
/// Builder for mesh charts with waterfall effect
/// </summary>
public class MeshWaterfallChartBuilder : BaseChart3DBuilder
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="chartStyle">Current chart style</param>
    /// <param name="canvas">Current canvas</param>
    public MeshWaterfallChartBuilder(ChartStyle3D chartStyle, IBitmapService canvas) : base(chartStyle, canvas)
    { }

    /// <summary>
    /// Adds the core elements to the chart
    /// </summary>
    public override void AddChartCore()
    {
        var pts = Points;
        var pts1 = new Point3D[pts.GetLength(0), pts.GetLength(1)];
        var zValues = new double[pts.GetLength(0), pts.GetLength(1)];
        ChartStyle.Zmin = Chart3DHelper.ZDataMin(pts);
        ChartStyle.Zmax = Chart3DHelper.ZDataMax(pts);

        for (var i = 0; i < pts.GetLength(0); i++)
        {
            for (var j = 0; j < pts.GetLength(1); j++)
            {
                zValues[i, j] = pts[i, j].Z;
                pts1[i, j] = new Point3D(pts[i, j].X, pts[i, j].Y, pts[i, j].Z);
                pts[i, j] = Chart3DHelper.Normalize3D(pts[i, j], ChartStyle, TransformationMatrix);
            }
        }

        // Using the z-order method for mesh drawing
        for (var i = 0; i < pts.GetLength(0) - 1; i++)
        {
            int ii;
            if (ChartStyle.Elevation >= 0)
            {
                ii = i;
                if (ChartStyle.Azimuth is >= -180 and < 0)
                {
                    ii = pts.GetLength(0) - 2 - i;
                }
            }
            else
            {
                ii = pts.GetLength(0) - 2 - i;
                if (ChartStyle.Azimuth is >= -180 and < 0)
                {
                    ii = i;
                }
            }
            for (var j = 0; j < pts.GetLength(1) - 1; j++)
            {
                var jj = j;
                if (ChartStyle.Elevation < 0)
                {
                    jj = pts.GetLength(1) - 2 - j;
                }

                var path = new SKPath();
                path.AddPoly(new[] { new SKPoint((float)pts[ii, jj].X, (float)pts[ii, jj].Y),
                    new SKPoint((float)pts[ii, jj + 1].X, (float)pts[ii, jj + 1].Y),
                    new SKPoint((float)pts[ii + 1, jj + 1].X, (float)pts[ii + 1, jj + 1].Y),
                    new SKPoint((float)pts[ii + 1, jj].X, (float)pts[ii + 1, jj].Y) });

                var paint = StrokeMeshElement(zValues[ii, jj]);
                ChartCanvas.DrawPath(path, paint);

                //plg = new Polygon();
                //plg.Points.Add(new Point(pts[ii, jj].X, pts[ii, jj].Y));
                //plg.Points.Add(new Point(pts[ii, jj + 1].X, pts[ii, jj + 1].Y));
                //plg.Points.Add(new Point(pts[ii + 1, jj + 1].X, pts[ii + 1, jj + 1].Y));
                //plg.Points.Add(new Point(pts[ii + 1, jj].X, pts[ii + 1, jj].Y));

                //plg.Stroke = Brushes.Black;
                //plg.StrokeThickness = ChartStyle.MeshLineWidth;
                //plg.Fill = Brushes.White;
                //if (!ChartStyle.IsHiddenLine)
                //{
                //    plg.Fill = Brushes.Transparent;
                //}
                //if (ChartStyle.IsColormap)
                //{
                //    plg.Stroke = GetBrushDependingOnValue(zValues[ii, jj], ChartStyle.Zmin, ChartStyle.Zmax);
                //}
                //ChartCanvas.Children.Add(plg);
            }
        }

        // Draw curtain
        var pta = new Point3D[4];
        for (var i = 0; i < pts1.GetLength(0); i++)
        {
            var jj = pts1.GetLength(0) - 1;
            if (ChartStyle.Elevation >= 0)
            {
                if (ChartStyle.Azimuth is >= -90 and <= 90)
                {
                    jj = 0;
                }
            }
            else if (ChartStyle.Elevation < 0)
            {
                jj = 0;
                if (ChartStyle.Azimuth is >= -90 and <= 90)
                {
                    jj = pts1.GetLength(0) - 1;
                }
            }

            if (i >= pts1.GetLength(0) - 1)
            {
                continue;
            }

            pta[0] = new Point3D(pts1[i, jj].X, pts1[i, jj].Y, pts1[i, jj].Z);
            pta[1] = new Point3D(pts1[i + 1, jj].X, pts1[i + 1, jj].Y, pts1[i + 1, jj].Z);
            pta[2] = new Point3D(pts1[i + 1, jj].X, pts1[i + 1, jj].Y, ChartStyle.Zmin);
            pta[3] = new Point3D(pts1[i, jj].X, pts1[i, jj].Y, ChartStyle.Zmin);
            for (var k = 0; k < 4; k++)
            {
                pta[k] = Chart3DHelper.Normalize3D(pta[k], ChartStyle, TransformationMatrix);
            }

            var path = new SKPath();
            path.AddPoly(new[] { new SKPoint((float)pta[0].X, (float)pta[0].Y),
                new SKPoint((float)pta[1].X, (float)pta[1].Y),
                new SKPoint((float)pta[2].X, (float)pta[2].Y),
                new SKPoint((float)pta[3].X, (float)pta[3].Y)});

            //var paint = StrokeMeshElement(zValues[ii, jj]);
            //ChartCanvas.DrawPath(path, paint);


            //plg = new Polygon
            //{
            //    Stroke = Brushes.Black,
            //    StrokeThickness = ChartStyle.MeshLineWidth,
            //    Fill = Brushes.White
            //};
            //plg.Points.Add(new Point(pta[0].X, pta[0].Y));
            //plg.Points.Add(new Point(pta[1].X, pta[1].Y));
            //plg.Points.Add(new Point(pta[2].X, pta[2].Y));
            //plg.Points.Add(new Point(pta[3].X, pta[3].Y));
            //if (!ChartStyle.IsHiddenLine)
            //{
            //    plg.Fill = Brushes.Transparent;
            //}
            //if (ChartStyle.IsColormap)
            //{
            //    plg.Stroke = GetBrushDependingOnValue(pts1[i, jj].Z, ChartStyle.Zmin, ChartStyle.Zmax);
            //}
            //ChartCanvas.Children.Add(plg);
        }

        //for (var j = 0; j < pts1.GetLength(1); j++)
        //{
        //    var ii = 0;
        //    if (ChartStyle.Elevation >= 0)
        //    {
        //        if (ChartStyle.Azimuth is >= 0 and <= 180)
        //        {
        //            ii = pts1.GetLength(1) - 1;
        //        }
        //    }
        //    else if (ChartStyle is { Elevation: < 0, Azimuth: >= -180 and <= 0 })
        //    {
        //        ii = pts1.GetLength(1) - 1;
        //    }

        //    if (j >= pts1.GetLength(1) - 1)
        //    {
        //        continue;
        //    }

        //    pta[0] = new Point3D(pts1[ii, j].X, pts1[ii, j].Y, pts1[ii, j].Z);
        //    pta[1] = new Point3D(pts1[ii, j + 1].X, pts1[ii, j + 1].Y, pts1[ii, j + 1].Z);
        //    pta[2] = new Point3D(pts1[ii, j + 1].X, pts1[ii, j + 1].Y, ChartStyle.Zmin);
        //    pta[3] = new Point3D(pts1[ii, j].X, pts1[ii, j].Y, ChartStyle.Zmin);

        //    for (var k = 0; k < 4; k++)
        //    {
        //        pta[k] = Chart3DHelper.Normalize3D(pta[k], ChartStyle, TransformationMatrix);
        //    }

        //    plg = new Polygon
        //    {
        //        Stroke = Brushes.Black,
        //        StrokeThickness = ChartStyle.MeshLineWidth,
        //        Fill = Brushes.White
        //    };
        //    plg.Points.Add(new Point(pta[0].X, pta[0].Y));
        //    plg.Points.Add(new Point(pta[1].X, pta[1].Y));
        //    plg.Points.Add(new Point(pta[2].X, pta[2].Y));
        //    plg.Points.Add(new Point(pta[3].X, pta[3].Y));
        //    if (!ChartStyle.IsHiddenLine)
        //    {
        //        plg.Fill = Brushes.Transparent;
        //    }
        //    if (ChartStyle.IsColormap)
        //    {
        //        plg.Stroke = GetBrushDependingOnValue(pts1[ii, j].Z, ChartStyle.Zmin, ChartStyle.Zmax);
        //    }
        //    ChartCanvas.Children.Add(plg);
        //}
    }
}