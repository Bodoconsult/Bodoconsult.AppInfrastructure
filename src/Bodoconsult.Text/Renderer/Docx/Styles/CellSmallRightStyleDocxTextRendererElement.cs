// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CellSmallRightStyle"/> instances
/// </summary>
public class CellSmallRightStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CellSmallRightStyle _cellRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallRightStyleDocxTextRendererElement(CellSmallRightStyle cellRightStyle) : base(cellRightStyle)
    {
        _cellRightStyle = cellRightStyle;
        ClassName = "CellSmallRightStyle";
    }
}