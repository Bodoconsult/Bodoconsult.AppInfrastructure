// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CellSmallLeftStyle"/> instances
/// </summary>
public class CellSmallLeftStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly CellSmallLeftStyle _cellLeftStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallLeftStyleHtmlTextRendererElement(CellSmallLeftStyle cellLeftStyle) : base(cellLeftStyle)
    {
        _cellLeftStyle = cellLeftStyle;
        ClassName = cellLeftStyle.StyleName;
    }
}