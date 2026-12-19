// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CellExtraSmallLeftStyle"/> instances
/// </summary>
public class CellExtraSmallLeftStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly CellExtraSmallLeftStyle _cellLeftStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallLeftStyleHtmlTextRendererElement(CellExtraSmallLeftStyle cellLeftStyle) : base(cellLeftStyle)
    {
        _cellLeftStyle = cellLeftStyle;
        ClassName = cellLeftStyle.StyleName;
    }
}