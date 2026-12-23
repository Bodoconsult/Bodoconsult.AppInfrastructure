// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CellSmallRightStyle"/> instances
/// </summary>
public class CellSmallRightStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CellSmallRightStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallRightStyleWpfTextRendererElement(CellSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellSmallRightStyle";
    }
}