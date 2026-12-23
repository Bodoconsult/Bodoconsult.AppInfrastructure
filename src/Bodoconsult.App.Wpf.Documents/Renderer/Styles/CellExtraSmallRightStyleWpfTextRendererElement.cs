// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CellExtraSmallRightStyle"/> instances
/// </summary>
public class CellExtraSmallRightStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CellExtraSmallRightStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallRightStyleWpfTextRendererElement(CellExtraSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellExtraSmallRightStyle";
    }
}