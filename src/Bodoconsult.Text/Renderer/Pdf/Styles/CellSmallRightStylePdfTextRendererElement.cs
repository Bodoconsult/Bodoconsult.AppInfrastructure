// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CellSmallRightStyle"/> instances
/// </summary>
public class CellSmallRightStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CellSmallRightStyle _cellRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallRightStylePdfTextRendererElement(CellSmallRightStyle cellRightStyle) : base(cellRightStyle)
    {
        _cellRightStyle = cellRightStyle;
        ClassName = "CellSmallRightStyle";
    }
}