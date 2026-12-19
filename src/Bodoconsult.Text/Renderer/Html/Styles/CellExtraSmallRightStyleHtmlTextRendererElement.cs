// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CellExtraSmallRightStyle"/> instances
/// </summary>
public class CellExtraSmallRightStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly CellExtraSmallRightStyle _cellRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallRightStyleHtmlTextRendererElement(CellExtraSmallRightStyle cellRightStyle) : base(cellRightStyle)
    {
        _cellRightStyle = cellRightStyle;
        ClassName = "CellExtraSmallRightStyle";
    }
}