// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CellExtraSmallRightStyle"/> instances
/// </summary>
public class CellExtraSmallRightStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallRightStyle _cellRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallRightStylePdfTextRendererElement(CellExtraSmallRightStyle cellRightStyle) : base(cellRightStyle)
    {
        _cellRightStyle = cellRightStyle;
        ClassName = "CellExtraSmallRightStyle";
    }
}