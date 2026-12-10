// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;
using Bodoconsult.Charting.ChartBuilders;
using Bodoconsult.Charting.Extensions;
using Bodoconsult.Drawing.SkiaSharp.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Services;
using SkiaSharp;

namespace Bodoconsult.Charting.ChartHandlers;

// https://stackoverflow.com/questions/61044246/how-to-draw-complex-round-border-with-skiasharp

// https://swharden.com/csdv/skiasharp/skiasharp/

/// <summary>
/// Handles the creation process of a 2D chart
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="chartData">Current <see cref="ChartData"/> instance to use for chart drawing containing all data to use in the chart</param>
/// <param name="bitmapServiceFactory">Current factory for <see cref="IBitmapService"/> instance to use for chart creation</param>

public class Chart2DHandler(IChart2DData chartData, IBitmapServiceFactory bitmapServiceFactory) : IChart2DHandler
{

    /// <summary>
    /// Current <see cref="ChartData"/> instance to use for chart drawing containing all data to use in the chart
    /// </summary>
    public IChart2DData ChartData { get; } = chartData;

    /// <summary>
    /// Current <see cref="IBitmapServiceFactory"/> instance to create <see cref="IBitmapService"/> instances
    /// </summary>
    public IBitmapServiceFactory BitmapServiceFactory { get; } = bitmapServiceFactory;

    ///// <summary>
    ///// Set chart data to high resolution: 4500 x 3000 pixels
    ///// </summary>
    //public void SetChartToHighResolution()
    //{
    //    ChartData.Width = 4500;
    //    ChartData.Height = 3300;
    //    ChartData.FontSize = 70;
    //    ChartData.HighQuality = true;
    //    ChartData.BorderLineWidth = 2;
    //    ChartData.IntervalXLineWidth = 2;
    //    ChartData.IntervalYLineWidth = 2;
    //    ChartData.ChartBorderCornerRadius = 100;
    //    ChartData.CorrectiveFactor = 30;
    //    ChartData.ChartBorderWidth = 10;

    //    switch (ChartData.ChartType)
    //    {
    //        case ChartType.StackedBarChart:
    //        case ChartType.StackedColumn100Chart:
    //        case ChartType.StackedColumnChart:
    //            ChartData.SeriesLineWidth = 0;
    //            break;
    //        default:
    //            ChartData.SeriesLineWidth = 15;
    //            break;
    //    }
    //}


    /// <summary>
    /// Export chart as PNG file or JPEG if file extension of target file (ChartData.FileName) is .jpg or .jpeg
    /// </summary>
    public void Export()
    {
        ArgumentException.ThrowIfNullOrEmpty(ChartData.FileName);

        if (File.Exists(ChartData.FileName))
        {
            File.Delete(ChartData.FileName);
        }

        var fi = new FileInfo(ChartData.FileName);

        var ext = fi.Extension.ToLowerInvariant();

        var bs = CreateBitmap();

        switch (ext)
        {
            case ".jpg":
            case ".jpeg":

                // ToDo: add JPEG quality to ChartData
                bs.SaveAsJpeg(ChartData.FileName, ChartData.Quality);
                break;
            default:
                bs.SaveAsPng(ChartData.FileName);
                break;
        }
        
        bs.Dispose();
    }

    /// <summary>
    /// Export chart as PNG file memory stream
    /// </summary>
    public MemoryStream ExportMemoryStream()
    {
        using var bs = CreateBitmap();
        return bs.SaveAsMemoryStream();
    }

    /// <summary>
    /// Create a <see cref="BitmapService"/> instance with the chart included. Use this method instead of export if you want to enhance your charts with custom drawing (use BitmapService.CurrentCanvas)
    /// </summary>
    /// <returns><see cref="BitmapService"/> instance with the chart included</returns>
    public IBitmapService CreateBitmap()
    {
        // New bitmap
        var bs = BitmapServiceFactory.CreateInstance();
        bs.NewBitmap(ChartData.Width, ChartData.Height);

        // get chart measures
        var deltaX = (int)(ChartData.Width * ChartData.ChartShadow);
        var deltaY = (int)(ChartData.Width * ChartData.ChartShadow);

        var rectWidth = ChartData.Width - deltaX;
        var rectHeight = ChartData.Height - deltaY;

        var radius = (int)(ChartData.ChartBorderCornerRadius * 0.25);

        var effLeft = radius;
        var effTop = radius;
        var effWidth = ChartData.Width - deltaX - 2 * radius;
        var effHeight = ChartData.Height - deltaY - 2 * radius;

        var color1 = ChartData.ChartBackgroundColor.ToSkiaColor();
        var color2 = ChartData.ChartBackgroundSecondColor.ToSkiaColor();
        var borderColor = ChartData.BorderColor.ToSkiaColor();
        var shadowColor = ChartData.ChartShadowColor.ToSkiaColor();

        // Draw shadow and chart background: fill with gradients
        if (ChartData.BackGradientStyle == GradientStyle.TopBottom)
        {
            if (ChartData.ChartBorderCornerRadius > 0)
            {
                bs.DrawRoundedRectangle(deltaX, deltaY, deltaX + rectWidth, deltaY + rectHeight, shadowColor,
                    shadowColor,
                    ChartData.ChartBorderCornerRadius, ChartData.ChartBorderWidth);
                bs.DrawRoundedRectangleWithVerticalGradient(0, 0, rectWidth, rectHeight, color1, color2, borderColor,
                    ChartData.ChartBorderCornerRadius, ChartData.ChartBorderWidth);
            }
            else
            {
                bs.DrawRectangle(deltaX, deltaY, deltaX + rectWidth, deltaY + rectHeight, shadowColor, shadowColor,
                    ChartData.ChartBorderWidth);
                bs.DrawRectangle(0, 0, rectWidth, rectHeight, color1, borderColor,
                    ChartData.ChartBorderWidth);
            }
        }
        else // Draw shadow and chart background: fill with no gradients
        {
            if (ChartData.ChartBorderCornerRadius > 0)
            {
                bs.DrawRoundedRectangle(deltaX, deltaY, deltaX + rectWidth, deltaY + rectHeight, shadowColor,
                    shadowColor,
                    ChartData.ChartBorderCornerRadius, ChartData.ChartBorderWidth);
                bs.DrawRoundedRectangleWithVerticalGradient(0, 0, rectWidth, rectHeight, color1, color2, borderColor,
                    ChartData.ChartBorderCornerRadius, ChartData.ChartBorderWidth);
            }
            else
            {
                bs.DrawRectangle(deltaX, deltaY, deltaX + rectWidth, deltaY + rectHeight, shadowColor, shadowColor,
                    ChartData.ChartBorderWidth);
                bs.DrawRectangle(0, 0, rectWidth, rectHeight, color1, borderColor,
                    ChartData.ChartBorderWidth);
            }
        }

        if (ChartData.DataSource.Count == 0)
        {
            const string msg = "No data available! Keine Daten verfügbar!";

            bs.DrawText(msg, rectWidth / 2, rectHeight / 2, ChartData.FontName,
                ChartData.FontSize,
                SKColors.Black, SKTextAlign.Center);
        }
        else
        {
            var chart = CreateBaseChart();
            var bytes = chart.RenderImagePng(effWidth, effHeight);
            bs.DrawBitmap(bytes, effLeft, effTop, effLeft + effWidth, effTop + effHeight);

            // Copyright
            var copyright = ChartData.Copyright;

            if (!string.IsNullOrEmpty(copyright))
            {
                bs.DrawText(copyright, effLeft + effWidth - ChartData.ChartBorderCornerRadius - 5,
                    effTop + effHeight - 5, ChartData.FontName,
                    ChartData.CopyrightFontSizeDelta * ChartData.FontSize,
                    ChartData.CopyrightColor.ToSkiaColor(), SKTextAlign.Right);
            }
        }

        return bs;
    }

    /// <summary>
    /// Create the chart
    /// </summary>
    /// <returns></returns>
    private IChart2DBuilder CreateBaseChart()
    {
        AdjustChartDataToRequestedSize();

        if (ChartData.DataSource is null)
        {
            throw new Exception("ChartHandler.Export: DataSource is empty");
        }

        if (ChartData.PropertiesToUseForChart.Count == 0)
        {
            throw new Exception("ChartHandler.Export: PropertiesToUseForChart is empty");
        }

        if (string.IsNullOrEmpty(ChartData.XName))
        {
            ChartData.XName = ChartData.PropertiesToUseForChart[0];
        }

        if (string.IsNullOrEmpty(ChartData.XLabel))
        {
            ChartData.XLabel = ChartData.XName;
        }

        if (ChartData.LabelsForSeries.Count == 0)
        {
            ChartData.LabelsForSeries = [.. ChartData.PropertiesToUseForChart.Skip(1)];
        }

        IChart2DBuilder chart = ChartData.ChartType switch
        {
            ChartType.ColumnChart => new ColumnChartBuilder<ChartItemData>(ChartData),
            ChartType.BarChart => new BarChartBuilder<ChartItemData>(ChartData),
            ChartType.StackedBarChart => new StackedBarChartBuilder<ChartItemData>(ChartData),
            ChartType.PointChart => new PointChartBuilder<PointChartItemData>(ChartData),
            ChartType.StackedColumnChart => new StackedColumnChartBuilder<ChartItemData>(ChartData),
            ChartType.StackedColumn100Chart => new StackedColumn100ChartBuilder<ChartItemData>(ChartData),
            ChartType.PieChart => new PieChartBuilder<PieChartItemData>(ChartData),
            ChartType.LineChart => new LineChartBuilder<ChartItemData>(ChartData),
            ChartType.Histogram => new LineHistogramChartBuilder<ChartItemData>(ChartData),
            ChartType.StockChart => new StockChartBuilder<ChartItemData>(ChartData),
            _ => throw new NotImplementedException($"No such chart type: {ChartData.ChartType}")
        };

        chart.InitChart();
        chart.CreateChart();
        chart.Formatting();

        return chart;
    }

    private void AdjustChartDataToRequestedSize()
    {
        var ratio = (float)(1.0 + (ChartData.Width / 750F - 1F) * 0.92);

        if (ratio < 1)
        {
            ratio = 1;
        }

        ChartData.FontSize = ChartData.FontSize * ratio * 1.3f;
        ChartData.BorderLineWidth = (int)(ChartData.BorderLineWidth * ratio);
        ChartData.IntervalXLineWidth = (int)(ChartData.IntervalXLineWidth * ratio);
        ChartData.IntervalYLineWidth = (int)(ChartData.IntervalYLineWidth * ratio);
        ChartData.ChartBorderCornerRadius = (int)(ChartData.ChartBorderCornerRadius * ratio);
        //if (ChartData.Width>750)  ChartData.CorrectiveFactor = 30;
        ChartData.ChartBorderWidth = (int)(ChartData.ChartBorderWidth * ratio);
        ChartData.IntervalYLineWidth = (int)(ChartData.IntervalYLineWidth * ratio);
        ChartData.IntervalXLineWidth = (int)(ChartData.IntervalXLineWidth * ratio);

        ChartData.SeriesLineWidth = ChartData.ChartType switch
        {
            ChartType.StackedBarChart or ChartType.StackedColumn100Chart or ChartType.StackedColumnChart => 0,
            _ => (int)(ChartData.SeriesLineWidth * ratio * 1.2)
        };
    }
}