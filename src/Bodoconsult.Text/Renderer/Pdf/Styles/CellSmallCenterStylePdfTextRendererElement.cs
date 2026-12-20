// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CellSmallCenterStyle"/> instances
/// </summary>
public class CellSmallCenterStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CellSmallCenterStyle _cellCenterStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallCenterStylePdfTextRendererElement(CellSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _cellCenterStyle = cellCenterStyle;
        ClassName = "CellSmallCenterStyle";
    }
}