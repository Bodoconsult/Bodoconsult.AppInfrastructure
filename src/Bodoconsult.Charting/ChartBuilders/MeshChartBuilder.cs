// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using SkiaSharp;

namespace Bodoconsult.Charting.ChartBuilders;

/// <summary>
/// Builder for mesh 3D chart
/// </summary>
public class MeshChartBuilder : BaseChart3DBuilder
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="chartStyle">Current chart style</param>
    /// <param name="canvas">Current canvas</param>
    public MeshChartBuilder(ChartStyle3D chartStyle, IBitmapService canvas) : base(chartStyle, canvas)
    { }

    /// <summary>
    /// Adds the core elements to the chart
    /// </summary>
    public override void AddChartCore()
    {
        ArgumentNullException.ThrowIfNull(Points);

        var pts = Points;
        var zValues = new double[pts.GetLength(0), pts.GetLength(1)];
        ChartStyle.Zmin = Chart3DHelper.ZDataMin(pts);
        ChartStyle.Zmax = Chart3DHelper.ZDataMax(pts);

        for (var i = 0; i < pts.GetLength(0); i++)
        {
            for (var j = 0; j < pts.GetLength(1); j++)
            {
                zValues[i, j] = pts[i, j].Z;
                pts[i, j] = Chart3DHelper.Normalize3D(pts[i, j], ChartStyle, TransformationMatrix);
            }
        }

        // Draw mesh chart:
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
            }
        }
    }
}