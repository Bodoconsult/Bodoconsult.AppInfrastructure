// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="SubHeader"/> instances
/// </summary>
public class SubHeaderHtmlTextRendererElement : HtmlLinkTextRendererElementBase
{
    private readonly SubHeader _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderHtmlTextRendererElement(SubHeader style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}