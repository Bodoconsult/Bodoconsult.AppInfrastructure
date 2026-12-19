// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Office;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using DocumentFormat.OpenXml;
using System;
using System.Collections.Generic;
using Bodoconsult.App.Abstractions.Interfaces;
using Table = Bodoconsult.Text.Documents.Table;

namespace Bodoconsult.Text.Renderer.Docx.Blocks;

/// <summary>
/// Docx rendering element for <see cref="Documents.Table"/> instances
/// </summary>
public class TableDocxTextRendererElement : DocxTextRendererElementBase
{
    private readonly Table _table;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableDocxTextRendererElement(Table table) : base(table)
    {
        _table = table;
        ClassName = "TableStyle";
    }


    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(DocxTextDocumentRenderer renderer)
    {
        var style = renderer.Styleset.FindStyle(_table.StyleName);

        List<OpenXmlElement> runs;
        var rows = new List<DocxTableRow>();

        // Add header row if required
        if (!_table.IsNoHeader)
        {
            var dataRow = new DocxTableRow
            {
                IsHeaderRow = true,
                IsUnbordered = _table.IsUnbordered
            };

            foreach (var cell in _table.Columns)
            {
                var dataCell = new DocxTableCell();

                runs = [];

                DocxDocumentRendererHelper.RenderBlockInlinesToRunsForDocx(renderer, [new Span(cell.Name)], runs);
                dataCell.Items.AddRange(runs);

                dataCell.StyleId = GetStyleName(cell, _table.TableSize, true);

                dataRow.Cells.Add(dataCell);
            }

            rows.Add(dataRow);
        }

        // Data rows
        foreach (var row in _table.Rows)
        {
            var dataRow = new DocxTableRow
            {
                IsUnbordered = _table.IsUnbordered
            };

            foreach (var cell in row.Cells)
            {
                var dataCell = new DocxTableCell();

                runs = [];
                DocxDocumentRendererHelper.RenderBlockInlinesToRunsForDocx(renderer, cell.ChildInlines, runs);
                dataCell.Items.AddRange(runs);

                dataCell.StyleId = GetStyleName(cell.Column, _table.TableSize, false);

                dataRow.Cells.Add(dataCell);
            }

            rows.Add(dataRow);
        }

        renderer.DocxDocument.AddTable(rows, (ITypoTableStyle)style, _table.TagName);

        if (_table.ChildInlines.Count == 0)
        {
            return; // No legend
        }

        // Legend
        var childs = new List<Inline>();
        if (!string.IsNullOrEmpty(_table.CurrentPrefix))
        {
            childs.Add(new Span(_table.CurrentPrefix));
        }
        childs.AddRange(_table.ChildInlines);
        runs = [];
        DocxDocumentRendererHelper.RenderBlockInlinesToRunsForDocx(renderer, childs, runs);
        renderer.DocxDocument.AddParagraph(runs, "TableLegend");
    }

    private static string GetStyleName(Column column, TableSizeEnum tableSize, bool isHeader)
    {
        var prefix = isHeader ? "TableHeader" : "Cell";

        var size = tableSize switch
        {
            TableSizeEnum.Small => "Small",
            TableSizeEnum.ExtraSmall => "ExtraSmall",
            _ => string.Empty
        };

        if (column.DataType == typeof(double) || 
            column.DataType == typeof(float) || 
            column.DataType == typeof(short) || 
            column.DataType == typeof(int) || 
            column.DataType == typeof(long) || 
            column.DataType == typeof(Int128) || 
            column.DataType == typeof(byte))
        {
            return $"{prefix}{size}Right";
        }

        if (column.DataType == typeof(bool) || 
            column.DataType == typeof(DateTime))
        {
            return $"{prefix}{size}Center";
        }

        return $"{prefix}{size}Left";
    }
}