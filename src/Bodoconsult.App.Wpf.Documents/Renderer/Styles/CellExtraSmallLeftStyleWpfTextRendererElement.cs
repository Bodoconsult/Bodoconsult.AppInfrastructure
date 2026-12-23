// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CellExtraSmallLeftStyle"/> instances
/// </summary>
public class CellExtraSmallLeftStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallLeftStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallLeftStyleWpfTextRendererElement(CellExtraSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellExtraSmallLeftStyle";
    }
}