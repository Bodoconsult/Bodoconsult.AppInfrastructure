// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="SubHeaderStyle"/> instances
/// </summary>
public class SubHeaderStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly SubHeaderStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderStyleDocxTextRendererElement(SubHeaderStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}