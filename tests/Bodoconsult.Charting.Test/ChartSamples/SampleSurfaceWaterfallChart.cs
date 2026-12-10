// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Charts;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Test.ChartSamples;

/// <summary>
/// Sample implementation of a surface waterfall chart
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="bitmapServiceFactory">Factory for creating bitmap services</param>
public class SampleSurfaceWaterfallChart(IBitmapServiceFactory bitmapServiceFactory) : BaseSurfaceWaterfallChart(bitmapServiceFactory)
{

    /// <summary>
    /// Load values general data needed to draw the chart
    /// </summary>
    public override void LoadGeneralData()
    {
        ChartData.Xmin = -3;
        ChartData.Xmax = 3;
        ChartData.Ymin = -3;
        ChartData.Ymax = 3;
        ChartData.Zmin = -8;
        ChartData.Zmax = 8;
        ChartData.XTickDistance = 1;
        ChartData.YTickDistance = 1;
        ChartData.ZTickDistance = 4;

        ChartData.XSpacing = 0.2;
        ChartData.YSpacing = 0.2;

        base.LoadGeneralData();
    }

    /// <summary>
    /// Calculate the z-axis values for the 3D chart. May be overwritten for implementing own formulas or loading real world data
    /// </summary>
    public override void CalculateValues()
    {
        var pts = new TypoPoint3D[ChartData.XNumber, ChartData.YNumber];

        for (var i = 0; i < ChartData.XNumber; i++)
        {
            for (var j = 0; j < ChartData.YNumber; j++)
            {
                var x = ChartData.XLimitMin + i * ChartData.XSpacing;
                var y = ChartData.YLimitMin + j * ChartData.YSpacing;
                var z = 3 * Math.Pow(1 - x, 2) * Math.Exp(-x * x - (y + 1) * (y + 1)) - 10 *
                    // ReSharper disable once PossibleLossOfFraction
                    (0.2 * x - Math.Pow(x, 3) - Math.Pow(y, 5)) * Math.Exp(-x * x - y * y) - 1 / 3 *
                    Math.Exp(-(x + 1) * (x + 1) - y * y);
                pts[i, j] = new TypoPoint3D(x, y, z);
            }
        }

        ChartData.PointArray = pts;
    }
}