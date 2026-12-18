// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Blocks;

/// <summary>
/// PDF rendering element for <see cref="Code"/> instances
/// </summary>
public class CodePdfTextRendererElement : ParagraphPdfTextRendererElementBase
{
    private readonly Code _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodePdfTextRendererElement(Code code) : base(code)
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
        base.RenderIt(renderer);
        Paragraph = renderer.PdfDocument.AddCode(Content.ToString());
    }
}

/// <summary>
/// PDF rendering element for <see cref="SubHeader"/> instances
/// </summary>
public class SubHeaderPdfTextRendererElement : ParagraphPdfTextRendererElementBase
{
    private readonly SubHeader _paragraph;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderPdfTextRendererElement(SubHeader paragraph) : base(paragraph)
    {
        _paragraph = paragraph;
        ClassName = paragraph.StyleName;
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(PdfTextDocumentRenderer renderer)
    {
        base.RenderIt(renderer);
        Paragraph = renderer.PdfDocument.AddSubHeader(Content.ToString());
    }
}