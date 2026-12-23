// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderSmallLeftStyle"/> instances
/// </summary>
public class TableHeaderSmallLeftStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderSmallLeftStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallLeftStyleWpfTextRendererElement(TableHeaderSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderSmallLeftStyle";
    }
}