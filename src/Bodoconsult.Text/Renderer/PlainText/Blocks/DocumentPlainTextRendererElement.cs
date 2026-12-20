// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Text;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Interfaces;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// HTML rendering element for <see cref="Document"/> instances
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
public class DocumentPlainTextRendererElement(Document document) : ITextRendererElement
{
    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public void RenderIt(ITextDocumentRenderer renderer)
    {
        // Get the content of all inlines as string
        var sb = new StringBuilder();

        DocumentRendererHelper.RenderBlockChildsToPlain(renderer, document.ChildBlocks);

        DocumentRendererHelper.RenderInlineChildsToPlainText(renderer, sb, document.ChildInlines, string.Empty);
        renderer.Content.Append(sb);
    }
}