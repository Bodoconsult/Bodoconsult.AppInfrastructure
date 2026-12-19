// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CellSmallCenterStyle"/> instances
/// </summary>
public class CellSmallCenterStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly CellSmallCenterStyle _cellCenterStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallCenterStyleHtmlTextRendererElement(CellSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _cellCenterStyle = cellCenterStyle;
        ClassName = "CellSmallCenterStyle";
    }
}