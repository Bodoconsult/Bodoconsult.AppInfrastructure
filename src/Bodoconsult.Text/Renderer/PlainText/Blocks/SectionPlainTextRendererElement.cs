// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Text;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Interfaces;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// Plain text rendering element for <see cref="Section"/> instances
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
public class SectionPlainTextRendererElement(Section section) : ITextRendererElement
{
    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public void RenderIt(ITextDocumentRenderer renderer)
    {
        // Get the content of all inlines as string
        var sb = new StringBuilder();

        DocumentRendererHelper.RenderBlockChildsToPlain(renderer, section.ChildBlocks);

        DocumentRendererHelper.RenderInlineChildsToPlainText(renderer, sb, section.ChildInlines, string.Empty);
        renderer.Content.Append(sb);
    }
}