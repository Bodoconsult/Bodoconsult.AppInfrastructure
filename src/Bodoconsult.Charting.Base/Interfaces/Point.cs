// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// 2D point. Defaults to Points(0,0)
/// </summary>
public struct Point
{
    /// <summary>
    /// Default ctor. Defaults to Points(0,0)
    /// </summary>
    public Point()
    {
        X = 0;
        Y = 0;
    }

    /// <summary>
    /// Ctor providing X and Y values
    /// </summary>
    /// <param name="x">X value.  Default value is 0.</param>
    /// <param name="y">Y value.  Default value is 0.</param>
    public Point(double x, double y)
    {
        X = x;
        Y = y;
    }

    /// <summary>
    /// X value.  Default value is 0.
    /// </summary>
    public double X { get; set; }

    /// <summary>
    /// Y value.  Default value is 0.
    /// </summary>
    public double Y { get; set; }
}