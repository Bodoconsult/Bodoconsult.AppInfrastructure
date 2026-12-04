// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;
using Bodoconsult.Charting.Charts;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Test.ChartSamples;

/// <summary>
/// Sample implementation of a surface waterfall chart
/// </summary>
public class SampleSurfaceWaterfallChart : BaseSurfaceWaterfallChart
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="bitmapServiceFactory">Factory for creating bitmap services</param>
    public SampleSurfaceWaterfallChart(IBitmapServiceFactory bitmapServiceFactory) : base(bitmapServiceFactory)
    { }

    /// <summary>
    /// Load values general data needed to draw the chart
    /// </summary>
    public override void LoadGeneralData()
    {
        ChartStyle.Xmin = -3;
        ChartStyle.Xmax = 3;
        ChartStyle.Ymin = -3;
        ChartStyle.Ymax = 3;
        ChartStyle.Zmin = -8;
        ChartStyle.Zmax = 8;
        ChartStyle.XTickDistance = 1;
        ChartStyle.YTickDistance = 1;
        ChartStyle.ZTickDistance = 4;

        ChartStyle.XSpacing = 0.2;
        ChartStyle.YSpacing = 0.2;

        base.LoadGeneralData();
    }

    /// <summary>
    /// Calculate the z-axis values for the 3D chart. May be overwritten for implementing own formulas or loading real world data
    /// </summary>
    public override void CalculateValues()
    {
        var pts = new Point3D[ChartStyle.XNumber, ChartStyle.YNumber];

        for (var i = 0; i < ChartStyle.XNumber; i++)
        {
            for (var j = 0; j < ChartStyle.YNumber; j++)
            {
                var x = ChartStyle.XLimitMin + i * ChartStyle.XSpacing;
                var y = ChartStyle.YLimitMin + j * ChartStyle.YSpacing;
                var z = 3 * Math.Pow(1 - x, 2) * Math.Exp(-x * x - (y + 1) * (y + 1)) - 10 *
                    // ReSharper disable once PossibleLossOfFraction
                    (0.2 * x - Math.Pow(x, 3) - Math.Pow(y, 5)) * Math.Exp(-x * x - y * y) - 1 / 3 *
                    Math.Exp(-(x + 1) * (x + 1) - y * y);
                pts[i, j] = new Point3D(x, y, z);
            }
        }

        ChartStyle.PointArray = pts;
    }
}