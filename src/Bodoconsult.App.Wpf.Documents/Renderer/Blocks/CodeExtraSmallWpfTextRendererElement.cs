// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Blocks;

/// <summary>
/// WPF rendering element for <see cref="CodeExtraSmall"/> instances
/// </summary>
public class CodeExtraSmallWpfTextRendererElement : ParagraphWpfTextRendererElementBase
{
    private readonly CodeExtraSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallWpfTextRendererElement(CodeExtraSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}