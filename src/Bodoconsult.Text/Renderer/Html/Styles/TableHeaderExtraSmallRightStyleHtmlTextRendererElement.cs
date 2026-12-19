// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="TableHeaderExtraSmallRightStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallRightStyleHtmlTextRendererElement : CellStyleHtmlTextRendererElement
{
    private readonly TableHeaderExtraSmallRightStyle _tableHeaderRightStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallRightStyleHtmlTextRendererElement(TableHeaderExtraSmallRightStyle tableHeaderRightStyle) : base(tableHeaderRightStyle)
    {
        _tableHeaderRightStyle = tableHeaderRightStyle;
        ClassName = "TableHeaderExtraSmallRightStyle";
    }
}