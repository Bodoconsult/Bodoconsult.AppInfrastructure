// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="CodeSmallStyle"/> instances
/// </summary>
public class CodeSmallStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly CodeSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallStyleDocxTextRendererElement(CodeSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = "CodeSmallStyle";
    }
}