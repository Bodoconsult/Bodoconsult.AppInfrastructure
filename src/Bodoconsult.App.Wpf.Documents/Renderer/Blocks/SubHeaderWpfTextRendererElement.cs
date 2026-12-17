// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Blocks;

/// <summary>
/// WPF rendering element for <see cref="SubHeader"/> instances
/// </summary>
public class SubHeaderWpfTextRendererElement : ParagraphWpfTextRendererElementBase
{
    private readonly SubHeader _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderWpfTextRendererElement(SubHeader code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}