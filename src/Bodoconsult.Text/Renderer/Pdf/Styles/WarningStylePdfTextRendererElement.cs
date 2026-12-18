// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Styles;

/// <summary>
/// PDF rendering element for <see cref="WarningStyle"/> instances
/// </summary>
public class WarningStylePdfTextRendererElement : PdfParagraphStyleTextRendererElementBase
{
    private readonly WarningStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public WarningStylePdfTextRendererElement(WarningStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}