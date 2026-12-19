// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Text;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Interfaces;

namespace Bodoconsult.Text.Renderer.Rtf.Blocks;

/// <summary>
/// Rtf rendering element for <see cref="Cell"/> instances
/// </summary>
public class CellRtfTextRendererElement : RtfTextRendererElementBase
{
    private readonly Cell _cell;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellRtfTextRendererElement(Cell cell) : base(cell)
    {
        _cell = cell;
        ClassName = cell.StyleName;
    }

    /// <summary>
    /// Render cell to RTF string
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    /// <param name="sb">Current string builder</param>
    public void RenderToString(ITextDocumentRenderer renderer, StringBuilder sb)
    {
        var type = _cell.Column.DataType;

        var table = (Table)_cell.Column.Parent;

        var size = table.TableSize switch
        {
            TableSizeEnum.Small => "Small",
            TableSizeEnum.ExtraSmall => "ExtraSmall",
            _ => string.Empty
        };

        var style = (ParagraphStyleBase)renderer.Styleset.FindStyle($"Cell{size}{DocumentRendererHelper.GetAlignment(type)}Style");

        sb.Append(@"\intbl\pard\plain");
        sb.Append(RtfHelper.GetFormatSettings(style, renderer.Styleset, true));

        sb.Append('{');

        DocumentRendererHelper.RenderInlineChildsToRtf(renderer, sb, _cell.ChildInlines);

        sb.Append("}\\cell ");
    }
}