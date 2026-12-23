// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CellExtraSmallCenterStyle"/> instances
/// </summary>
public class CellExtraSmallCenterStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallCenterStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallCenterStyleWpfTextRendererElement(CellExtraSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellExtraSmallCenterStyle";
    }
}