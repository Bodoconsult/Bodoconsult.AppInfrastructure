// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Pdf.Interfaces;

/// <summary>
/// Table size enum
/// </summary>
public enum PdfTableSizeEnum
{
    /// <summary>
    /// Normal (CellLeftStyle, CellRightStyle, CellCenterStyle)
    /// </summary>
    Normal,
    /// <summary>
    /// Small (CellSmallLeftStyle, CellSmallRightStyle, CellSmallCenterStyle)
    /// </summary>
    Small,
    /// <summary>
    /// Extrasmall (CellExtraSmallLeftStyle, CellExtraSmallRightStyle, CellExtraSmallCenterStyle)
    /// </summary>
    ExtraSmall
}