// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;

namespace Bodoconsult.Charting.Test.ChartSamples;

/// <summary>
/// Represents a 3D surface chart for real world data
/// </summary>
public class RealWorldSurfaceChart : BaseSurfaceChart
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="points">Real world data for the chart (instead of math formula)</param>
    /// <param name="bitmapServiceFactory">Factory for creating bitmap services</param>
    public RealWorldSurfaceChart(Point3D[,] points, IBitmapServiceFactory bitmapServiceFactory): base(bitmapServiceFactory) 
    {
        Points = points;
    }

    /// <summary>
    /// Real world data for the chart (instead of math formula)
    /// </summary>
    public Point3D[,] Points { get;  }

    /// <summary>
    /// Load values general data needed to draw the chart
    /// </summary>
    public override void LoadGeneralData()
    {       
        ChartStyle.PointArray = Points;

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