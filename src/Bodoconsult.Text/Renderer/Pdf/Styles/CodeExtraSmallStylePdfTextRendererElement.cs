// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="CodeExtraSmallStyle"/> instances
/// </summary>
public class CodeExtraSmallStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly CodeExtraSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallStylePdfTextRendererElement(CodeExtraSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}