// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderExtraSmallRightStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallRightStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderExtraSmallRightStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallRightStyleWpfTextRendererElement(TableHeaderExtraSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderExtraSmallRightStyle";
    }
}