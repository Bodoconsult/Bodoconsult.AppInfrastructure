// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="SubHeaderStyle"/> instances
/// </summary>
public class SubHeaderStyleHtmlTextRendererElement : HtmlParagraphStyleTextRendererElementBase
{
    private readonly SubHeaderStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderStyleHtmlTextRendererElement(SubHeaderStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}