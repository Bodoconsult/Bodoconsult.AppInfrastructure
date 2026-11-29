// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.App.Wpf.Charting.Test.Data;

public class McpsSurfaceChartInputData
{
    public double StartValue { get; set; } = 1;

    public double ConstantValue { get; set; }

    public bool XPositive { get; set; } = true;

    public double Xmin { get; set; }

    public double Xmax { get; set; }

    public double Xspacing { get; set; } = 0.001;

    public bool YPositive { get; set; } = false;

    public double Xtick { get; set; } = double.NaN;

    public double Ymin { get; set; }

    public double Ymax { get; set; }

    public double Yspacing { get; set; } = 0.001;

    public double Ytick { get; set; } = double.NaN;

    public int TimePeriods { get; set; }

    /// <summary>
    /// Numberformat to use for all axis labels
    /// </summary>
    public string NumberFormat { get; set; } = "#,##0.00";

    /// <summary>
    /// Numberformat to use for z-axis labels only: default is value of <see cref="NumberFormat"/>
    /// </summary>
    public string NumberFormatZ { get; set; } = "#,##0.00";

}