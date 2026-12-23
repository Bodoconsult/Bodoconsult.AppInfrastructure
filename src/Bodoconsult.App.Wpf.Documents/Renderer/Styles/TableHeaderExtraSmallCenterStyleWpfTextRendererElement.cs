// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderExtraSmallCenterStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallCenterStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderExtraSmallCenterStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallCenterStyleWpfTextRendererElement(TableHeaderExtraSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableCenterExtraSmallHeaderStyle";
    }
}