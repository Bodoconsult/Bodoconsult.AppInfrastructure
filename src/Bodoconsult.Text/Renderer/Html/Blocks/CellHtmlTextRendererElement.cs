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
            renderer.Content.Append($"<{TagToUse} class=\"{ClassName}\">");
        }
        else
        {
            renderer.Content.Append($"<{TagToUse} class=\"{ClassName}\" style=\"{LocalCss}\">");
        }

        DocumentRendererHelper.RenderBlockChildsToHtml(renderer, Block.ChildBlocks);

        DocumentRendererHelper.RenderInlineChildsToHtml(renderer, sb, Block.ChildInlines);
        renderer.Content.Append(sb);
        renderer.Content.Append($"</{TagToUse}>{Environment.NewLine}");
    }

    private static string GetClassName(Cell cell)
    {
        var table = (Table)cell.Column.Parent;

        var size = table.TableSize switch
        {
            TableSizeEnum.Small => "Small",
            TableSizeEnum.ExtraSmall => "ExtraSmall",
            _ => string.Empty
        };
        
        if (cell.Column.DataType == typeof(double) || 
            cell.Column.DataType == typeof(float) || 
            cell.Column.DataType == typeof(short) || 
            cell.Column.DataType == typeof(int) || 
            cell.Column.DataType == typeof(long) || 
            cell.Column.DataType == typeof(Int128) || 
            cell.Column.DataType == typeof(byte))
        {
            return $"Cell{size}RightStyle";
        }

        if (cell.Column.DataType == typeof(bool) || 
            cell.Column.DataType == typeof(DateTime))
        {
            return $"Cell{size}CenterStyle";
        }

        return $"Cell{size}LeftStyle";
    }
}