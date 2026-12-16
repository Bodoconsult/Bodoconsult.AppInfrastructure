// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CodeExtraSmallStyle"/> instances
/// </summary>
public class CodeExtraSmallStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CodeExtraSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallStyleDocxTextRendererElement(CodeExtraSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = "CodeExtraSmallStyle";
    }
}