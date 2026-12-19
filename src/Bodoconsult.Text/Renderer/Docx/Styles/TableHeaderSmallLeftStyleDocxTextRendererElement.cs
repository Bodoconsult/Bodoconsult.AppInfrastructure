// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Styles;

/// <summary>
/// Docx rendering element for <see cref="TableHeaderSmallLeftStyle"/> instances
/// </summary>
public class TableHeaderSmallLeftStyleDocxTextRendererElement : DocxParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderSmallLeftStyle _tableHeaderStyle;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallLeftStyleDocxTextRendererElement(TableHeaderSmallLeftStyle tableHeaderStyle) : base(tableHeaderStyle)
    {
        _tableHeaderStyle = tableHeaderStyle;
        ClassName = "TableHeaderSmallLeftStyle";
    }
}