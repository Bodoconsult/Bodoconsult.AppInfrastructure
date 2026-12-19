// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="TableHeaderSmallRightStyle"/> instances
/// </summary>
public class TableHeaderSmallRightStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly TableHeaderSmallRightStyle _tableHeaderRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallRightStyleHtmlTextRendererElement(TableHeaderSmallRightStyle tableHeaderRightStyle) : base(tableHeaderRightStyle)
    {
        _tableHeaderRightStyle = tableHeaderRightStyle;
        ClassName = "TableHeaderSmallRightStyle";
    }
}