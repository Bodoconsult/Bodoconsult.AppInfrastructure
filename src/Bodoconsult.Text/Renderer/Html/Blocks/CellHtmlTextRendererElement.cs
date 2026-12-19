// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Interfaces;
using System;
using System.Text;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="Cell"/> instances
/// </summary>
public class CellHtmlTextRendererElement : HtmlTextRendererElementBase
{
    private readonly Cell _cell;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellHtmlTextRendererElement(Cell cell) : base(cell)
    {
        _cell = cell;
        ClassName = GetClassName(cell);
        TagToUse = "td";
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(ITextDocumentRenderer renderer)
    {
        // Get the content of all inlines as string
        var sb = new StringBuilder();

        var isUnbordered = false;

        if (_cell.Column.Parent is Table table)
        {
            isUnbordered = table.IsUnbordered;
        }

        if (isUnbordered)
        {
            LocalCss = string.IsNullOrEmpty(LocalCss) ? "border-style: none;" : $"{LocalCss}border-style: none;";
        }

        if (string.IsNullOrEmpty(LocalCss))
        {
            renderer.Content.AppendLine($"<{TagToUse} class=\"{ClassName}\">");
        }
        else
        {
            renderer.Content.AppendLine($"<{TagToUse} class=\"{ClassName}\" style=\"{LocalCss}\">");
        }

        DocumentRendererHelper.RenderBlockChildsToHtml(renderer, Block.ChildBlocks);

        DocumentRendererHelper.RenderInlineChildsToHtml(renderer, sb, Block.ChildInlines);
        renderer.Content.Append(sb);
        renderer.Content.Append($"</{TagToUse}>{Environment.NewLine}");
    }

    private string GetClassName(Cell cell)
    {
        if (cell.Column.DataType == typeof(double))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(float))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(short))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(int))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(long))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(Int128))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(byte))
        {
            return "CellRightStyle";
        }
        if (cell.Column.DataType == typeof(bool))
        {
            return "CellCenterStyle";
        }
        if (cell.Column.DataType == typeof(DateTime))
        {
            return "CellCenterStyle";
        }

        // ToDo: Other alignments
        return "CellLeftStyle";
    }
}