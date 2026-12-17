// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="SubHeaderStyle"/> instances
/// </summary>
public class SubHeaderStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly SubHeaderStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderStyleWpfTextRendererElement(SubHeaderStyle style) : base(style)
    {
        _style = style;
        ClassName = style.Name;
    }
}