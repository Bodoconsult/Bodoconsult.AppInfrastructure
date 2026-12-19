// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CellExtraSmallLeftStyle"/> instances
/// </summary>
public class CellExtraSmallLeftStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallLeftStyle _cellLeftStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallLeftStyleDocxTextRendererElement(CellExtraSmallLeftStyle cellLeftStyle) : base(cellLeftStyle)
    {
        _cellLeftStyle = cellLeftStyle;
        ClassName = "CellExtraSmallLeftStyle";
    }
}