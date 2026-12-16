// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Blocks;

/// <summary>
/// Docx rendering element for <see cref="CodeSmall"/> instances
/// </summary>
public class CodeSmallDocxTextRendererElement : ParagraphDocxTextRendererElementBase
{
    private readonly CodeSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallDocxTextRendererElement(CodeSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}