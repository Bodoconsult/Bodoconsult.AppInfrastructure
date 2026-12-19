// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CellSmallRightStyle"/> instances
/// </summary>
public class CellSmallRightStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly CellSmallRightStyle _cellRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallRightStyleHtmlTextRendererElement(CellSmallRightStyle cellRightStyle) : base(cellRightStyle)
    {
        _cellRightStyle = cellRightStyle;
        ClassName = "CellSmallRightStyle";
    }
}