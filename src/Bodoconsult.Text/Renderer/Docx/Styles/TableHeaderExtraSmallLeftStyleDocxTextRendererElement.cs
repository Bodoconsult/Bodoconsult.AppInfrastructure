// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="TableHeaderExtraSmallLeftStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallLeftStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderExtraSmallLeftStyle _tableHeaderStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallLeftStyleDocxTextRendererElement(TableHeaderExtraSmallLeftStyle tableHeaderStyle) : base(tableHeaderStyle)
    {
        _tableHeaderStyle = tableHeaderStyle;
        ClassName = "TableHeaderExtraSmallLeftStyle";
    }
}