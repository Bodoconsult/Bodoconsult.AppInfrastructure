// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Charts;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Test.ChartSamples;

/// <summary>
/// Represents a 3D surface chart for real world data
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="points">Real world data for the chart (instead of math formula)</param>
/// <param name="bitmapServiceFactory">Factory for creating bitmap services</param>
public class RealWorldSurfaceChart(TypoPoint3D[,] points, IBitmapServiceFactory bitmapServiceFactory) : BaseSurfaceChart(bitmapServiceFactory)
{

    /// <summary>
    /// Real world data for the chart (instead of math formula)
    /// </summary>
    public TypoPoint3D[,] Points { get; } = points;

    /// <summary>
    /// Load values general data needed to draw the chart
    /// </summary>
    public override void LoadGeneralData()
    {       
        ChartData.PointArray = Points;

        base.LoadGeneralData();
    }

    /// <summary>
    /// Calculate the z-axis values for the 3D chart. May be overwritten for implementing own formulas or loading real world data
    /// </summary>
    public override void CalculateValues()
    {
        // Do nothing here, because we already have the values in the Points
    }
}