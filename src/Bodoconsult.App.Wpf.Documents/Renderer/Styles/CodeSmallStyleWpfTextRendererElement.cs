// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CodeSmallStyle"/> instances
/// </summary>
public class CodeSmallStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CodeSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallStyleWpfTextRendererElement(CodeSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = "CodeSmallStyle";
    }
}