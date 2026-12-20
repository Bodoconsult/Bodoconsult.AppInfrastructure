// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Text;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Interfaces;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// Plain text rendering element for <see cref="TotSection"/> instances
/// </summary>
/// <remarks>
/// Default ctor
/// </remarks>
public class TotSectionPlainTextRendererElement(TotSection totSection) : ITextRendererElement
{
    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public void RenderIt(ITextDocumentRenderer renderer)
    {
        // Get the content of all inlines as string
        if (totSection.ChildBlocks.Count == 0)
        {
            return;
        }

        var style = (ParagraphStyleBase)renderer.Styleset.FindStyle("TotHeadingStyle");
        var sectionStyle = (PageStyleBase)renderer.Styleset.FindStyle("DocumentStyle");

        // Get the content of all inlines as string
        var sb = new StringBuilder();

        var pr = new PlainTextParagraphFormatter(renderer.CheckContent(renderer.Document.DocumentMetaData.TotHeading),
            style, sectionStyle);
        pr.CalculateValues();
        pr.FormatText();
        sb.Append(pr.GetFormattedText());

        DocumentRendererHelper.RenderBlockChildsToPlain(renderer, totSection.ChildBlocks);

        DocumentRendererHelper.RenderInlineChildsToPlainText(renderer, sb, totSection.ChildInlines, string.Empty);
        renderer.Content.Append(sb);
    }
}