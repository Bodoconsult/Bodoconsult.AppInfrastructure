// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Windows.Media;
using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.App.Wpf.Extensions;

/// <summary>
/// Extension methods for <see cref="TypoBrush"/>
/// </summary>
public static class TypoBrushExtensions
{
    /// <summary>
    /// Get an WPF SolidColorBrush from a <see cref="TypoBrush"/> instance
    /// </summary>
    /// <param name="brush">Current <see cref="TypoBrush"/> instance</param>
    /// <returns>WPF SolidColorBrush</returns>
    public static SolidColorBrush ToSolidBrush(this TypoBrush brush)
    {
        var color = brush.TypoColor;
        return new SolidColorBrush(Color.FromArgb(color.A, color.R, color.G, color.B));
    }
}