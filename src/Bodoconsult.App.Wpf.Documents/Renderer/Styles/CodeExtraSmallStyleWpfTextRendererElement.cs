// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CodeExtraSmallStyle"/> instances
/// </summary>
public class CodeExtraSmallStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CodeExtraSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallStyleWpfTextRendererElement(CodeExtraSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = "CodeExtraSmallStyle";
    }
}