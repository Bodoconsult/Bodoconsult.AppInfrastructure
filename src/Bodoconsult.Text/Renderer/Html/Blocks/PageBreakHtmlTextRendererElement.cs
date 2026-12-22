// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Interfaces;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="PageBreak"/> instances
/// </summary>
public class PageBreakHtmlTextRendererElement : HtmlTextRendererElementBase
{
    private readonly PageBreak _pageBreak;

    /// <summary>
    /// Default ctor
    /// </summary>
    public PageBreakHtmlTextRendererElement(PageBreak pageBreak) : base(pageBreak)
    {
        _pageBreak = pageBreak;
        ClassName = pageBreak.StyleName;
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(ITextDocumentRenderer renderer)
    {
        // Do nothing
    }
}