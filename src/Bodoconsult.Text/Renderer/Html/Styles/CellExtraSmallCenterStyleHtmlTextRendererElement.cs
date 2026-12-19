// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CellExtraSmallCenterStyle"/> instances
/// </summary>
public class CellExtraSmallCenterStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly CellExtraSmallCenterStyle _cellCenterStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallCenterStyleHtmlTextRendererElement(CellExtraSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _cellCenterStyle = cellCenterStyle;
        ClassName = "CellCenterStyle";
    }
}