// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Interface for all data needed for a 2D chart to be created
/// </summary>
public interface IChart2DData : IChartData, IChart2DStyle
{
    /// <summary>
    /// Data source to be shown in the chart
    /// </summary>
    List<IChartItemData> DataSource { get; set; }

    /// <summary>
    /// Chart type to use for the chart
    /// </summary>
    ChartType ChartType { get; set; }

    /// <summary>
    /// Contains all properties of the type contained in <see cref="DataSource"/> to be used as chart series.
    /// First element is always used as X-Axis
    /// </summary>
    List<string> PropertiesToUseForChart { get; set; }

    /// <summary>
    /// Contains all the labels used for legends in a chart
    /// </summary>
    List<string> LabelsForSeries { get; set; }

    /// <summary>
    /// Name of the property representing the X-Axis values
    /// </summary>
    string XName { get; set; }

    ///// <summary>
    ///// Name of copyright holder to print on the chart
    ///// </summary>
    //string Copyright { get; set; }

    /// <summary>
    /// Export image quality between 1 and 100 for JPEG export
    /// </summary>
    int Quality { get; set; }
}