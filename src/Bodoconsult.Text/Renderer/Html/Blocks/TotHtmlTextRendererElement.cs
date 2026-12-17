// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="Tot"/> instances
/// </summary>
public class TotHtmlTextRendererElement : HtmlLinkTextRendererElementBase
{
    private readonly Tot _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TotHtmlTextRendererElement(Tot style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}