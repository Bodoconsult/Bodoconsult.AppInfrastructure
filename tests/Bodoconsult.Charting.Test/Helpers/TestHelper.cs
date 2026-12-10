// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.


using System;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Charting.Base.Interfaces;
using NUnit.Framework;

namespace Bodoconsult.Charting.Test.Helpers;

public static class TestHelper
{
    private static string _testDataPath;

    public static string TestDataPath
    {
        get
        {

            if (!string.IsNullOrEmpty(_testDataPath)) return _testDataPath;

            var path = new DirectoryInfo(new FileInfo(Assembly.GetExecutingAssembly().Location).DirectoryName).Parent.Parent.Parent.FullName;

            _testDataPath = Path.Combine(path, "TestData");

            if (!Directory.Exists(_testDataPath)) Directory.CreateDirectory(_testDataPath);

            return _testDataPath;
        }
    }

    /// <summary>
    /// Start an app by file name
    /// </summary>
    /// <param name="fileName"></param>
    public static void StartFile(string fileName)
    {
        if (!Debugger.IsAttached)
        {
            return;
        }

        ArgumentNullException.ThrowIfNull(fileName);
        Assert.That(File.Exists(fileName));

        var p = new Process {StartInfo = new ProcessStartInfo
        {
            UseShellExecute = true, 
            FileName = fileName
        }};
        p.Start();
    }

    /// <summary>
    /// Load a default style for the 2D charts
    /// </summary>
    /// <param name="highResolution"></param>
    public static IChart2DStyle LoadDefaultChart2DStyle(bool highResolution = false)
    {
        var chartStyle = GlobalValues.DefaultTypography().Chart2DStyle;

        if (highResolution)
        {
            chartStyle.Width = 4500;
            chartStyle.Height = 2781;
            chartStyle.FontSize = 12;
        }

        chartStyle.CopyrightFontSizeDelta = 0.6F;
        chartStyle.BackgroundColor = TypoColors.Transparent;

        //chartStyle.AxisLineColor = Color.DarkBlue;
        //chartStyle.BackGradientStyle = GradientStyle.TopBottom;
        //chartStyle.BackgroundColor = Color.White;
        //chartStyle.BackgroundSecondColor = Color.LightBlue;
        //chartStyle.CopyrightFontSizeDelta = 0.6F;

        chartStyle.Copyright = "(c) Testfirma";

        return chartStyle;
    }

    /// <summary>
    /// Load a default style for the 3D charts
    /// </summary>
    /// <param name="highResolution"></param>
    public static IChart3DStyle LoadDefaultChart3DStyle(bool highResolution = false)
    {
        var chartStyle = GlobalValues.DefaultTypography().Chart3DStyle;

        if (highResolution)
        {
            chartStyle.Width = 4500;
            chartStyle.Height = 2781;
            chartStyle.FontSize = 12;
        }

        chartStyle.CopyrightFontSizeDelta = 0.6F;
        chartStyle.BackgroundColor = TypoColors.Transparent;

        //chartStyle.AxisLineColor = Color.DarkBlue;
        //chartStyle.BackGradientStyle = GradientStyle.TopBottom;
        //chartStyle.BackgroundColor = Color.White;
        //chartStyle.BackgroundSecondColor = Color.LightBlue;
        //chartStyle.CopyrightFontSizeDelta = 0.6F;

        chartStyle.Copyright = "(c) Testfirma";

        return chartStyle;
    }

    public static DataTable GetDataTable(string fileName)
    {
        var path = Path.Combine(TestDataPath, fileName);

        return JsonXmlHelper.GetDataTableFromXml(path);
    }

    /// <summary>
    /// The path where the test results are saved in
    /// </summary>
    public static string TestResultPath => @"c:\temp\";
}