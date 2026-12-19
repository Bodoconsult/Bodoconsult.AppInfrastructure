// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CellSmallLeftStyle"/> instances
/// </summary>
public class CellSmallLeftStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CellSmallLeftStyle _cellLeftStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallLeftStyleDocxTextRendererElement(CellSmallLeftStyle cellLeftStyle) : base(cellLeftStyle)
    {
        _cellLeftStyle = cellLeftStyle;
        ClassName = "CellSmallLeftStyle";
    }
}