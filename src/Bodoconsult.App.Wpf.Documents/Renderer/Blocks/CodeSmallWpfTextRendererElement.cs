// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Blocks;

/// <summary>
/// WPF rendering element for <see cref="CodeSmall"/> instances
/// </summary>
public class CodeSmallWpfTextRendererElement : ParagraphWpfTextRendererElementBase
{
    private readonly CodeSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallWpfTextRendererElement(CodeSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}