// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Charting.Base.Interfaces;

/// <summary>
/// Contains all data needed for a chart
/// </summary>
public class ChartData : IChartData, ICloneable
{
    private int _quality = 75;

    /// <summary>
    /// Default ctor
    /// </summary>
    public ChartData()
    {
        BaseConstructor();
        DataSource = new List<IChartItemData>();
    }

    private void BaseConstructor()
    {
        ChartStyle = new ChartStyle();
        PropertiesToUseForChart = new List<string>();
        LabelsForSeries = new List<string>();
    }

    /// <summary>
    /// Data source to be shown in the chart
    /// </summary>
    public IList<IChartItemData> DataSource { get; set; }

    /// <summary>
    /// Contains all formatting properties of a chart
    /// </summary>
    public ChartStyle ChartStyle { get; set; }

    /// <summary>
    /// Chart type to use for the chart
    /// </summary>
    public ChartType ChartType { get; set; }

    /// <summary>
    /// File name the chart has to be saved to
    /// </summary>
    public string FileName { get; set; }

    /// <summary>
    /// Contains all properties of the type contained in <see cref="ChartData.DataSource"/> to be used as chart series.
    /// First element is always used as X-Axis
    /// </summary>
    public IList<string> PropertiesToUseForChart { get; set; }

    /// <summary>
    /// Contains all the labels used for legends in a chart
    /// </summary>
    public IList<string> LabelsForSeries { get; set; }

    /// <summary>
    /// Name of the property representing the X-Axis values
    /// </summary>
    public string XName { get; set; }

    /// <summary>
    /// Export image quality between 1 and 100 for JPEG export
    /// </summary>
    public int Quality
    {
        get => _quality;
        set
        {
            if (value is < 0 or > 100)
            {
                _quality = 100;
                return;
            }
            _quality = value;
        }
    }

    /// <summary>
    /// Creates a shallow clone of the object. ChartStyle is cloned explicitly.
    /// </summary>
    /// <returns></returns>
    public object Clone()
    {
        var erg = (ChartData)MemberwiseClone();
        erg.ChartStyle = (ChartStyle)ChartStyle.Clone();
        return erg;
    }
}
