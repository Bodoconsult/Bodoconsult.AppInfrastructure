// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CellSmallCenterStyle"/> instances
/// </summary>
public class CellSmallCenterStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CellSmallCenterStyle _cellCenterStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallCenterStyleDocxTextRendererElement(CellSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _cellCenterStyle = cellCenterStyle;
        ClassName = "CellSmallCenterStyle";
    }
}