// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="TableHeaderSmallCenterStyle"/> instances
/// </summary>
public class TableHeaderSmallCenterStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly TableHeaderSmallCenterStyle _tableHeaderStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallCenterStyleHtmlTextRendererElement(TableHeaderSmallCenterStyle tableHeaderStyle) : base(tableHeaderStyle)
    {
        _tableHeaderStyle = tableHeaderStyle;
        ClassName = "TableCenterSmallHeaderStyle";
    }
}