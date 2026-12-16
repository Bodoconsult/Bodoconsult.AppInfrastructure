// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Blocks;

/// <summary>
/// PDF rendering element for <see cref="CodeExtraSmall"/> instances
/// </summary>
public class CodeExtraSmallPdfTextRendererElement : ParagraphPdfTextRendererElementBase
{
    private readonly CodeExtraSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallPdfTextRendererElement(CodeExtraSmall code) : base(code)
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
        // ToDo: extra small
        base.RenderIt(renderer);
        Paragraph = renderer.PdfDocument.AddCodeExtraSmall(Content.ToString());
    }
}