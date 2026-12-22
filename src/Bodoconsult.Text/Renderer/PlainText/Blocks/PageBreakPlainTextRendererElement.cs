// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Interfaces;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// Plain text rendering element for <see cref="PageBreak"/> instances
/// </summary>
public class PageBreakPlainTextRendererElement : ITextRendererElement
{
    private readonly PageBreak _pageBreak;

    /// <summary>
    /// Default ctor
    /// </summary>
    public PageBreakPlainTextRendererElement(PageBreak pageBreak)
    {
        _pageBreak = pageBreak;
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public void RenderIt(ITextDocumentRenderer renderer)
    {
        // Do nothing
    }
}