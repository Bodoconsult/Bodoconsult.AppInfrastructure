// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderSmallRightStyle"/> instances
/// </summary>
public class TableHeaderSmallRightStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderSmallRightStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallRightStyleWpfTextRendererElement(TableHeaderSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderSmallRightStyle";
    }
}