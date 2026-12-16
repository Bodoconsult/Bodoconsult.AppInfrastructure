// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Blocks;

/// <summary>
/// Docx rendering element for <see cref="CodeExtraSmall"/> instances
/// </summary>
public class CodeExtraSmallDocxTextRendererElement : ParagraphDocxTextRendererElementBase
{
    private readonly CodeExtraSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallDocxTextRendererElement(CodeExtraSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}