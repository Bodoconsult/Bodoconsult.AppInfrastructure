// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using System.Diagnostics;
using System.Globalization;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;

namespace Bodoconsult.Charting.Helpers;

/// <summary>
/// Helper class for 3D charting
/// </summary>
public static class Chart3DHelper
{
    /// <summary>
    /// Get minimum value for x-axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>X-axis minimum value</returns>
    public static double XDataMin(TypoPoint3D[,] pointArray)
    {
        var xmin = double.PositiveInfinity;
        for (var i = 0; i < pointArray.GetLength(0); i++)
        {
            for (var j = 0; j < pointArray.GetLength(1); j++)
            {
                xmin = Math.Min(xmin, pointArray[i, j].X);
            }
        }
        return xmin;
    }

    /// <summary>
    /// Get maximum value for x-axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>X-axis maximum value</returns>
    public static double XDataMax(TypoPoint3D[,] pointArray)
    {
        var xmax = double.NegativeInfinity;
        for (var i = 0; i < pointArray.GetLength(0); i++)
        {
            for (var j = 0; j < pointArray.GetLength(1); j++)
            {
                xmax = Math.Max(xmax, pointArray[i, j].X);
            }
        }
        return xmax;
    }

    /// <summary>
    /// Get minimum value for y-axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>Y-axis minimum value</returns>
    public static double YDataMin(TypoPoint3D[,] pointArray)
    {
        var ymin = double.PositiveInfinity;
        for (var i = 0; i < pointArray.GetLength(0); i++)
        {
            for (var j = 0; j < pointArray.GetLength(1); j++)
            {
                ymin = Math.Min(ymin, pointArray[i, j].Y);
            }
        }
        return ymin;
    }

    /// <summary>
    /// Get maximum value for y-axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>Y-axis maximum value</returns>
    public static double YDataMax(TypoPoint3D[,] pointArray)
    {
        var ymax = double.NegativeInfinity;
        for (var i = 0; i < pointArray.GetLength(0); i++)
        {
            for (var j = 0; j < pointArray.GetLength(1); j++)
            {
                ymax = Math.Max(ymax, pointArray[i, j].Y);
            }
        }
        return ymax;
    }

    /// <summary>
    /// Get minimum value for z-axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>Z-axis minimum value</returns>
    public static double ZDataMin(TypoPoint3D[,] pointArray)
    {
        var zmin = double.PositiveInfinity;
        for (var i = 0; i < pointArray.GetLength(0); i++)
        {
            for (var j = 0; j < pointArray.GetLength(1); j++)
            {
                zmin = Math.Min(zmin, pointArray[i, j].Z);
            }
        }
        return zmin;
    }

    /// <summary>
    /// Get maximum value for z-axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>Z-axis maximum value</returns>
    public static double ZDataMax(TypoPoint3D[,] pointArray)
    {
        var zmax = double.NegativeInfinity;
        for (var i = 0; i < pointArray.GetLength(0); i++)
        {
            for (var j = 0; j < pointArray.GetLength(1); j++)
            {
                zmax = Math.Max(zmax, pointArray[i, j].Z);
            }
        }
        return zmax;
    }

    /// <summary>
    /// Get the eight points defining grid dimensions
    /// </summary>
    /// <param name="chartData">Chart data</param>
    /// <returns>8 points defining the grid</returns>
    public static TypoPoint3D[] GetGridPoints(IChart3DData chartData)
    {
        var pta = new TypoPoint3D[8];
        pta[0] = new TypoPoint3D(chartData.Xmax, chartData.Ymin, chartData.Zmin);
        pta[1] = new TypoPoint3D(chartData.Xmin, chartData.Ymin, chartData.Zmin);
        pta[2] = new TypoPoint3D(chartData.Xmin, chartData.Ymax, chartData.Zmin);
        pta[3] = new TypoPoint3D(chartData.Xmin, chartData.Ymax, chartData.Zmax);
        pta[4] = new TypoPoint3D(chartData.Xmin, chartData.Ymin, chartData.Zmax);
        pta[5] = new TypoPoint3D(chartData.Xmax, chartData.Ymin, chartData.Zmax);
        pta[6] = new TypoPoint3D(chartData.Xmax, chartData.Ymax, chartData.Zmax);
        pta[7] = new TypoPoint3D(chartData.Xmax, chartData.Ymax, chartData.Zmin);
        return pta;
    }

    /// <summary>
    /// Get the coordinates of the chart box
    /// </summary>
    /// <param name="chartData">Chart data</param>
    /// <returns>4 points defining the chart box</returns>
    public static TypoPoint3D[] GetCoordinatesOfChartBox(IChart3DData chartData)
    {
        var pta = GetGridPoints(chartData);

        var pts = new TypoPoint3D[4];
        int[] npts = [0, 1, 2, 3];

        if (chartData.Elevation >= 0)
        {
            npts = chartData.Azimuth switch
            {
                >= -180 and < -90 => [1, 2, 7, 6],
                >= -90 and < 0 => [0, 1, 2, 3],
                >= 0 and < 90 => [7, 0, 1, 4],
                >= 90 and <= 180 => [2, 7, 0, 5],
                _ => npts
            };
        }
        else
        {
            npts = chartData.Azimuth switch
            {
                >= -180 and < -90 => [1, 0, 7, 6],
                >= -90 and < 0 => [0, 7, 2, 3],
                >= 0 and < 90 => [7, 2, 1, 4],
                >= 90 and <= 180 => [2, 1, 0, 5],
                _ => npts
            };
        }

        for (var i = 0; i < 4; i++)
        {
            pts[i] = pta[npts[i]];
        }

        return pts;
    }

    /// <summary>
    /// Get 2D coordinates from 3D coordinates
    /// </summary>
    /// <param name="pt">Point</param>
    /// <param name="chartData">Chart data</param>
    /// <param name="transformationMatrix">Current transformation matrix</param>
    /// <returns>Normalized point</returns>
    public static TypoPoint3D Normalize3D(TypoPoint3D pt, IChart3DData chartData, Matrix3D transformationMatrix)
    {
        var result = new TypoPoint3D();

        // Normalize the point
        var x1 = (pt.X - chartData.Xmin) / (chartData.Xmax - chartData.Xmin) - 0.5;
        var y1 = (pt.Y - chartData.Ymin) / (chartData.Ymax - chartData.Ymin) - 0.5;
        var z1 = (pt.Z - chartData.Zmin) / (chartData.Zmax - chartData.Zmin) - 0.5;

        // Perform transformation on the point using matrix m
        var transFormResult = transformationMatrix.Transform(new TypoPoint3D(x1, y1, z1));
        result.X = transFormResult.X;
        result.Y = transFormResult.Y;
        
        // Coordinate transformation from World to Device system
        var xShift = 1.05d;
        var xScale = 1.0d;
        var yShift = 1.0d;
        var yScale = 1.0d;
        if (chartData.Title == "No Title")
        {
            yShift = 0.95;
            yScale = 1.0;
        }
        if (chartData.IsColormap)
        {
            xShift = 0.97;
            xScale = 0.98;
        }
        result.X = (xShift + xScale * result.X) * chartData.Width / 2; //+ chartStyle.Width * 0.03;
        result.Y = (yShift - yScale * result.Y) * chartData.Height / 2; //- chartStyle.Height * 0.03;

        Debug.Print("{0}/{1}/{2}  ---> {3}/{4}/{5}", pt.X, pt.Y, pt.Z, result.X, result.Y, result.Z);
        return result;
    }

    /// <summary>
    /// Elevate azimuth
    /// </summary>
    /// <param name="elevation">Elevation</param>
    /// <param name="azimuth">Azimuth</param>
    /// <returns>A 3D matrix</returns>
    public static Matrix3D AzimuthElevation(double elevation, double azimuth)
    {
        elevation = elevation switch
        {
            > 90.0 => 90.0,
            < -90.0 => -90.0,
            _ => elevation
        };

        azimuth = azimuth switch
        {
            > 180.0 => 180.0,
            < -180.0 => -180.0,
            _ => azimuth
        };

        elevation = elevation * Math.PI / 180.0;
        azimuth = azimuth * Math.PI / 180.0;
        var m33 = Math.Sin(elevation);
        var m32 = Math.Cos(elevation);
        var m21 = Math.Sin(azimuth);
        var m11 = Math.Cos(azimuth);
        return new Matrix3D(m11, -m33 * m21, m32 * m21, 0.0, m21, m33 * m11, -m32 * m11, 0.0, 0.0, m32, m33, 0.0, 0.0, 0.0, 0.0, 1.0);
    }

    /// <summary>
    /// Get the minimum and maximum for y-axis of a line chart
    /// </summary>
    /// <param name="minimum">minimum value found in a chart series for the line chart</param>
    /// <param name="maximum">maximum value found in a chart series for the line chart</param>
    /// <returns>Interval for grid on y-axis</returns>
    public static double GetMinMaxForAxis(ref double minimum, ref double maximum)
    {
        var delta = Math.Abs(maximum - minimum);

        var length = 0;

        if (delta < 1)
        {

            var deltaString = delta.ToString("0.0000000000000000", CultureInfo.InvariantCulture);

            for (var i = 2; i < deltaString.Length; i++)
            {
                if (deltaString[i] == '0')
                {
                    continue;
                }

                length = i;
                break;
            }

            length -= 1;

        }
        else
        {
            length = ((int)delta).ToString("0").Length - 2;
        }

        var p = Math.Pow(10, length);

        var count = (int)(delta / p);

        if (count > 10)
        {
            p *= 5;

            count = (int)(delta / p);

            if (count > 10)
            {
                p *= 2;
            }
        }

        p = delta < 1 ? 1 / p : p;

        var min = Math.Floor(minimum / p) * p;
        var max = Math.Ceiling(maximum / p) * p;

        //if (max - maximum > 0.5 * x) max = max - 0.5 * (1 / x);
        //if (min - minimum > 0.5 * x) min = min + 0.5 * (1 / x);


        minimum = min;
        maximum = max;
        return p;
    }

    /// <summary>
    /// Get the scaling for y-axis of a line Chart
    /// </summary>
    /// <param name="minimum">minimum value found in a Chart series for the line Chart</param>
    /// <param name="maximum">maximum value found in a Chart series for the line Chart</param>
    /// <returns>Interval for grid on y-axis</returns>
    public static double GetScalingForAxis(double minimum, double maximum)
    {
        return GetMinMaxForAxis(ref minimum, ref maximum);
    }
}