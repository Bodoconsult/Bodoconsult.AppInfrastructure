// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;
using Bodoconsult.Charting.ChartBuilders;
using Bodoconsult.Charting.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Services;
using NUnit.Framework;
using System;
using System.Collections.Generic;
using System.IO;
using System.Text;

namespace Bodoconsult.Charting.Test.ChartBuilders;

internal class SurfaceChartBuilderTests
{
    private readonly string _tempPath = Path.GetTempPath();

    [Test]
    public void CreateChart_ValidSetup_ChartCreated()
    {
        // Arrange 
        var fileName = Path.Combine(_tempPath, "SurfaceChartBuilderTests.jpg");
        FileSystemHelper.DeleteFile(fileName);

        var cs = new ChartStyle3D
        {
            PointArray = DataHelper.GetHistoPointArray()
        };

        cs.Xmin = Chart3DHelper.XDataMin(cs.PointArray);
        cs.Xmax = Chart3DHelper.XDataMax(cs.PointArray);
        cs.Ymin = Chart3DHelper.YDataMin(cs.PointArray);
        cs.Ymax = Chart3DHelper.YDataMax(cs.PointArray);
        cs.Zmin = Chart3DHelper.ZDataMin(cs.PointArray);
        cs.Zmax = Chart3DHelper.ZDataMax(cs.PointArray);

        cs.XTickDistance = (cs.Xmax - cs.Xmin)/10;
        cs.YTickDistance = (cs.Ymax - cs.Ymin)/10;
        cs.ZTickDistance = (cs.Zmax - cs.Zmin)/10;

        cs.XNumberFormat = "0";
        cs.YNumberFormat = "0%";

        var bs = new BitmapService();

        var builder = new SurfaceChartBuilder(cs, bs);

        // Act  
        builder.CreateChart();
        bs.SaveAsJpeg(fileName);

        // Assert
        FileSystemHelper.RunInDebugMode(fileName);
    }
}