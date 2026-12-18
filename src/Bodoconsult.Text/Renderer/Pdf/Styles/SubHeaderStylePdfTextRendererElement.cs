// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="SubHeaderStyle"/> instances
/// </summary>
public class SubHeaderStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly SubHeaderStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderStylePdfTextRendererElement(SubHeaderStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}