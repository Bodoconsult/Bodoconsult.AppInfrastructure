// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CellExtraSmallCenterStyle"/> instances
/// </summary>
public class CellExtraSmallCenterStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallCenterStyle _cellCenterStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallCenterStyleDocxTextRendererElement(CellExtraSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _cellCenterStyle = cellCenterStyle;
        ClassName = "CellExtraSmallCenterStyle";
    }
}