// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Windows;
using Bodoconsult.Text.Documents;
using Paragraph = System.Windows.Documents.Paragraph;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Blocks;

/// <summary>
/// Base renderer implementation for HTML elements
/// </summary>
public class PageBreakWpfTextRendererElement : WpfTextRendererElementBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="block">Current block</param>
    public PageBreakWpfTextRendererElement(Block block) : base(block)
    { }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(WpfTextDocumentRenderer renderer)
    {
        renderer.Dispatcher.Invoke(() =>
        {
            var paragraph = new Paragraph();
            var style = (Style)renderer.StyleSet["Normal"];
            paragraph.Style = style;

            paragraph.Inlines.Add(new System.Windows.Documents.Span());
            paragraph.BreakPageBefore = true;

            renderer.CurrentSection.Blocks.Add(paragraph);
        });
    }
}