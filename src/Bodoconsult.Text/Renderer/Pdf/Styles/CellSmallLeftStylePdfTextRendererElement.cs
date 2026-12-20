// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CellSmallLeftStyle"/> instances
/// </summary>
public class CellSmallLeftStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CellSmallLeftStyle _cellLeftStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallLeftStylePdfTextRendererElement(CellSmallLeftStyle cellLeftStyle) : base(cellLeftStyle)
    {
        _cellLeftStyle = cellLeftStyle;
        ClassName = "CellSmallLeftStyle";
    }
}