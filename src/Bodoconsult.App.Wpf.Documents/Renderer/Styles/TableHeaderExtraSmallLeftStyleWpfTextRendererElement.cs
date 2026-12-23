// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderExtraSmallLeftStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallLeftStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderExtraSmallLeftStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallLeftStyleWpfTextRendererElement(TableHeaderExtraSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderExtraSmallLeftStyle";
    }
}