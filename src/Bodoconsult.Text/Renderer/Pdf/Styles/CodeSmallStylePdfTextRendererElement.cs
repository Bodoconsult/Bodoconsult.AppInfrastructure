// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CodeSmallStyle"/> instances
/// </summary>
public class CodeSmallStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CodeSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallStylePdfTextRendererElement(CodeSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}