// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CellSmallLeftStyle"/> instances
/// </summary>
public class CellSmallLeftStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CellSmallLeftStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallLeftStyleWpfTextRendererElement(CellSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellSmallLeftStyle";
    }
}