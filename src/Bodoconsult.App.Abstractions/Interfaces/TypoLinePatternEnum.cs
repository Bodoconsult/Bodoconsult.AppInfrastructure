// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.App.Abstractions.Interfaces;

/// <summary>
/// Line patterns available
/// </summary>
public enum TypoLinePatternEnum
{
    /// <summary>
    /// Solid pattern
    /// </summary>
    Solid = 0,
    /// <summary>
    /// Dashed pattern
    /// </summary>
    Dash = 1,
    /// <summary>
    /// Dotted pattern
    /// </summary>
    Dot = 2,
    /// <summary>
    /// Dashed and dotted pattern
    /// </summary>
    DashDot = 3,
    /// <summary>
    /// No pattern
    /// </summary>
    None = 4
}