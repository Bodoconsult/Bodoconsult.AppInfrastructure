// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CellExtraSmallCenterStyle"/> instances
/// </summary>
public class CellExtraSmallCenterStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallCenterStyle _cellCenterStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallCenterStylePdfTextRendererElement(CellExtraSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _cellCenterStyle = cellCenterStyle;
        ClassName = "CellExtraSmallCenterStyle";
    }
}