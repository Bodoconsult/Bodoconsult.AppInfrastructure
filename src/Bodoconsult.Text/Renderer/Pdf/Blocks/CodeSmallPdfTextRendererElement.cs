// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Blocks;

/// <summary>
/// PDF rendering element for <see cref="CodeSmall"/> instances
/// </summary>
public class CodeSmallPdfTextRendererElement : ParagraphPdfTextRendererElementBase
{
    private readonly CodeSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallPdfTextRendererElement(CodeSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(PdfTextDocumentRenderer renderer)
    {
        // ToDo: small
        base.RenderIt(renderer);
        Paragraph = renderer.PdfDocument.AddCodeSmall(Content.ToString());
    }
}