// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderSmallCenterStyle"/> instances
/// </summary>
public class TableHeaderSmallCenterStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderSmallCenterStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallCenterStyleWpfTextRendererElement(TableHeaderSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableCenterSmallHeaderStyle";
    }
}