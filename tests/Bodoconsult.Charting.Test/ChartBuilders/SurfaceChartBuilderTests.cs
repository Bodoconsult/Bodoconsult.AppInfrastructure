// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Charting.ChartBuilders;
using NUnit.Framework;
using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Helpers;
using Bodoconsult.App.Wpf.Charting.Test.Helpers;
using Bodoconsult.Charting.Interfaces;
using Bodoconsult.Drawing.SkiaSharp.Services;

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

        var cs = new ChartStyle3D();
        cs.PointArray = DataHelper.GetHistoPointArray();


        var bs = new BitmapService();

        var builder = new SurfaceChartBuilder(cs, bs);

        // Act  
        builder.CreateChart();
        bs.SaveAsJpeg(fileName);

        // Assert
        FileSystemHelper.RunInDebugMode(fileName);
    }
}