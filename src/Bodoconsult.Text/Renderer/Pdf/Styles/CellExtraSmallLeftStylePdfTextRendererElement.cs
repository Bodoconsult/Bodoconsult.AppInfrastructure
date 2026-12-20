// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CellExtraSmallLeftStyle"/> instances
/// </summary>
public class CellExtraSmallLeftStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallLeftStyle _cellLeftStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallLeftStylePdfTextRendererElement(CellExtraSmallLeftStyle cellLeftStyle) : base(cellLeftStyle)
    {
        _cellLeftStyle = cellLeftStyle;
        ClassName = "CellLeftStyle";
    }
}