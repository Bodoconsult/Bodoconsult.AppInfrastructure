// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

using System.Diagnostics;
using System.Windows.Media.Media3D;
using Bodoconsult.App.Wpf.Charting.Interfaces;

namespace Bodoconsult.App.Wpf.Charting.Helpers;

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
    public static double XDataMin(Point3D[,] pointArray)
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
    /// Get maximum value for x axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>X-axis maximum value</returns>
    public static double XDataMax(Point3D[,] pointArray)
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
    public static double YDataMin(Point3D[,] pointArray)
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
    /// Get maximum value for y axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>Y-axis maximum value</returns>
    public static double YDataMax(Point3D[,] pointArray)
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
    public static double ZDataMin(Point3D[,] pointArray)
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
    /// Get maximum value for z axis
    /// </summary>
    /// <param name="pointArray">Array of 3D points</param>
    /// <returns>Z-axis maximum value</returns>
    public static double ZDataMax(Point3D[,] pointArray)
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
    /// <returns>8 points defining the grid</returns>
    public static Point3D[] GetGridPoints(ChartStyle3D chartStyle)
    {
        var pta = new Point3D[8];
        pta[0] = new Point3D(chartStyle.Xmax, chartStyle.Ymin, chartStyle.Zmin);
        pta[1] = new Point3D(chartStyle.Xmin, chartStyle.Ymin, chartStyle.Zmin);
        pta[2] = new Point3D(chartStyle.Xmin, chartStyle.Ymax, chartStyle.Zmin);
        pta[3] = new Point3D(chartStyle.Xmin, chartStyle.Ymax, chartStyle.Zmax);
        pta[4] = new Point3D(chartStyle.Xmin, chartStyle.Ymin, chartStyle.Zmax);
        pta[5] = new Point3D(chartStyle.Xmax, chartStyle.Ymin, chartStyle.Zmax);
        pta[6] = new Point3D(chartStyle.Xmax, chartStyle.Ymax, chartStyle.Zmax);
        pta[7] = new Point3D(chartStyle.Xmax, chartStyle.Ymax, chartStyle.Zmin);
        return pta;
    }

    /// <summary>
    /// Get the coordinates of the chart box
    /// </summary>
    /// <returns>4 points defining the chart box</returns>
    public static Point3D[] GetCoordinatesOfChartBox(ChartStyle3D chartStyle)
    {
        var pta = GetGridPoints(chartStyle);

        var pts = new Point3D[4];
        int[] npts = [0, 1, 2, 3];

        if (chartStyle.Elevation >= 0)
        {
            npts = chartStyle.Azimuth switch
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
            npts = chartStyle.Azimuth switch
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
    /// <param name="chartStyle">Chart style</param>
    /// <param name="transformationMatrix">Current transformation matrix</param>
    /// <returns>Normalized point</returns>
    public static Point3D Normalize3D(Point3D pt, ChartStyle3D chartStyle, Matrix3D transformationMatrix)
    {
        var result = new Point3D();

        // Normalize the point
        var x1 = (pt.X - chartStyle.Xmin) / (chartStyle.Xmax - chartStyle.Xmin) - 0.5;
        var y1 = (pt.Y - chartStyle.Ymin) / (chartStyle.Ymax - chartStyle.Ymin) - 0.5;
        var z1 = (pt.Z - chartStyle.Zmin) / (chartStyle.Zmax - chartStyle.Zmin) - 0.5;

        // Perform transformation on the point using matrix m
        result.X = transformationMatrix.Transform(new Point3D(x1, y1, z1)).X;
        result.Y = transformationMatrix.Transform(new Point3D(x1, y1, z1)).Y;

        // Coordinate transformation from World to Device system
        var xShift = 1.05;
        double xScale = 1;
        var yShift = 1.05;
        var yScale = 0.9;
        if (chartStyle.Title == "No Title")
        {
            yShift = 0.95;
            yScale = 1;
        }
        if (chartStyle.IsColormap)
        {
            xShift = 0.95;
            xScale = 0.9;
        }
        result.X = (xShift + xScale * result.X) * chartStyle.Width / 2 + chartStyle.Width * 0.03;
        result.Y = (yShift - yScale * result.Y) * chartStyle.Height / 2 - chartStyle.Height * 0.03;

        //Debug.Print("{0}/{1}/{2}  ---> {3}/{4}/{5}", pt.X, pt.Y, pt.Z, result.X, result.Y, result.Z);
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

            var deltaString = delta.ToString("0.0000000000000000");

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