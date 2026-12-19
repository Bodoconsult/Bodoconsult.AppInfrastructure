// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CellExtraSmallRightStyle"/> instances
/// </summary>
public class CellExtraSmallRightStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallRightStyle _cellRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallRightStyleDocxTextRendererElement(CellExtraSmallRightStyle cellRightStyle) : base(cellRightStyle)
    {
        _cellRightStyle = cellRightStyle;
        ClassName = "CellExtraSmallRightStyle";
    }
}