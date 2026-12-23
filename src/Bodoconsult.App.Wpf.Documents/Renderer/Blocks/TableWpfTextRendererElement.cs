// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.


using Bodoconsult.App.Abstractions.Helpers;
using Bodoconsult.App.Wpf.Documents.Helpers;
using Bodoconsult.Pdf.PdfSharp;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Microsoft.AspNetCore.Components.RenderTree;
using System.Windows;
using System.Windows.Documents;
using System.Windows.Media;
using Windows.UI.StartScreen;
using Paragraph = System.Windows.Documents.Paragraph;
using SolidColorBrush = System.Windows.Media.SolidColorBrush;
using Table = Bodoconsult.Text.Documents.Table;
using Thickness = System.Windows.Thickness;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Blocks;

/// <summary>
/// WPF rendering element for <see cref="Bodoconsult.Text.Documents.Table"/> instances
/// </summary>
public class TableWpfTextRendererElement : WpfTextRendererElementBase
{
    private readonly Table _table;
    private string size;
    private int padding; 

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableWpfTextRendererElement(Table table) : base(table)
    {
        _table = table;
        ClassName = "TableStyle";

        size = _table.TableSize switch
        {
            TableSize.Small => "Small",
            TableSize.ExtraSmall => "ExtraSmall",
            _ => string.Empty
        };

        
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(WpfTextDocumentRenderer renderer)
    {
        var tableStyle = (TableStyle)renderer.Styleset.FindStyle("TableStyle");

        var cellstyle = (ParagraphStyleBase)renderer.Styleset.FindStyle($"TableHeader{size}LeftStyle");

        padding = (int)(MeasurementHelper.GetDiuFromPoint(cellstyle.FontSize) * 0.15);


        // Create the Table...
        renderer.Dispatcher.Invoke(() =>
        {
            var table1 = new System.Windows.Documents.Table
            {
                Margin = new Thickness(0, MeasurementHelper.GetDiuFromCm(tableStyle.Margins.Top), 0, MeasurementHelper.GetDiuFromCm(tableStyle.Margins.Bottom)),
                Padding = WpfDocumentRendererHelper.NoMarginThickness,
                CellSpacing = 0
            };

            // ...and add it to the FlowDocument Blocks collection.
            renderer.CurrentSection.Blocks.Add(table1);

            // Set some global formatting properties for the table.
            //table1.CellSpacing = 10;
            table1.Background = Brushes.White;

            //// Calculate columns lengths
            //var sectionStyle = (SectionStyle)renderer.StyleSet.FindName("SectionStyle");

            //var width = sectionStyle?.ColumnWidth ?? 15;

            //CalculateColumnWidth(_table, width, cellstyle.FontSize);

            // Columns
            var rowGroup = CreateColumns(table1);

            // Header row
            CreateHeaderRow(renderer, rowGroup);

            // Content
            foreach (var tableRow in _table.Rows)
            {
                CreateDataRow(renderer, rowGroup, tableRow);
            }
        });
    }

    private static void CalculateColumnWidth(Table dt, double availableWidth, double fontSizeinMm)
    {
        const int columnMaxLength = 25;

        var charWidth = fontSizeinMm * 0.06;

        // Calculate maxlength for columns (column name)
        if (!dt.IsNoHeader)
        {
            foreach (var col in dt.Columns)
            {
                var len = col.Name.Length;
                if (col.MaxLength < len)
                {
                    col.MaxLength = len;
                }
            }
        }

        // Calculate maxlength for columns (column name)
        foreach (var r in dt.Rows)
        {
            for (var i = 0; i < dt.Columns.Count; i++)
            {
                var cell = r.Cells[i];

                var col = dt.Columns[i];

                var length = GetContentLength(cell);

                if (col.MaxLength < length)
                {
                    col.MaxLength = length;
                }
            }
        }

        // ToDo: FitToWidth
        //if (!dt.FitToWidth)
        //{
        //    // Do not adjust the table to column width
        //    foreach (var col in dt.Columns)
        //    {
        //        if (col.MaxLength > columnMaxLength)
        //        {
        //            col.MaxLength = columnMaxLength;
        //        }

        //        col.Width = col.MaxLength * charWidth;
        //    }

        //    return;
        //}

        // Adjust the table to column width
        double width = 0;
        var count = 0;

        foreach (var col in dt.Columns)
        {
            if (col.MaxLength > columnMaxLength)
            {
                count++;
            }
            else
            {
                width += col.MaxLength * charWidth;
            }
        }

        //var availableWidth = dt.Width == 0 ? StyleSet.TypeAreaWidth.Value : dt.Width - 2 * table.LeftPadding.Centimeter - table.RightPadding.Centimeter;

        var remainingWidth = availableWidth - width;

        if (count > 0)
        {
            // At least one long columns found
            var longColWidth = remainingWidth / count;

            foreach (var col in dt.Columns)
            {
                if (col.MaxLength > 25)
                {
                    col.Width = longColWidth;
                }
                else
                {
                    col.Width = col.MaxLength * charWidth;
                }
            }

            return;
        }

        // No long columns found: make all columns broader
        var addWidth = remainingWidth / dt.Columns.Count;

        foreach (var col in dt.Columns)
        {
            col.Width = col.MaxLength * charWidth + addWidth;
        }
    }

    private static int GetContentLength(Cell cell)
    {
        var length = 0;
        foreach (var inline in cell.ChildInlines)
        {
            if (inline is Value value)
            {
                length += value.Content.Length;
            }
        }
        return length;
    }

    private TableRowGroup CreateColumns(System.Windows.Documents.Table table)
    {
        // https://stackoverflow.com/questions/1491285/wpf-flowdocument-table-autofit-option

        foreach (var tableColumn in _table.Columns)
        {
            //var width = MeasurementHelper.GetDiuFromCm(tableColumn.Width);

            //GridLength gridLength;

            //if (tableColumn.DataType == typeof(string))
            //{
            //    gridLength = GridLength.Auto;
            //}
            //else
            //{
                //gridLength = new GridLength(width);
            //}

            var column = new TableColumn
            {
                Background = Brushes.White,
                //Width = gridLength
            };

            table.Columns.Add(column);
        }

        table.RowGroups.Add(new TableRowGroup());

        var rowGroup = table.RowGroups[0];
        return rowGroup;
    }

    private void CreateHeaderRow(WpfTextDocumentRenderer renderer, TableRowGroup rowGroup)
    {
        if (_table.IsNoHeader)
        {
            return;
        }

        var row = new TableRow();
        rowGroup.Rows.Add(row);
        foreach (var tableColumn in _table.Columns)
        {
            var alignment = DocumentRendererHelper.GetAlignment(tableColumn.DataType);

            var p = new Paragraph(new Run(tableColumn.Name));
            var style = (Style)renderer.StyleSet[$"TableHeader{size}{alignment}Style"];
            p.Style = style;

            var cell = new TableCell(p);

            if (_table.IsUnbordered)
            {
                cell.Padding = new Thickness(0, padding, padding, padding);
                cell.BorderBrush = new SolidColorBrush(Colors.Transparent);
                cell.BorderThickness = new Thickness(0);
            }
            else
            {
                cell.Padding = new Thickness(padding, padding, padding, padding);
                cell.BorderBrush = new SolidColorBrush(Colors.Black);
                cell.BorderThickness = new Thickness(1, 1, 1, 1);
            }

            row.Cells.Add(cell);
        }
    }

    private void CreateDataRow(WpfTextDocumentRenderer renderer, TableRowGroup rowGroup, Row tableRow)
    {
        var row = new TableRow();
        rowGroup.Rows.Add(row);
        foreach (var dataCell in tableRow.Cells)
        {
            var alignment = DocumentRendererHelper.GetAlignment(dataCell.Column.DataType);

            var p = new Paragraph();
            var style = (Style)renderer.StyleSet[$"Cell{size}{alignment}Style"];
            p.Style = style;

            WpfDocumentRendererHelper.RenderBlockInlinesToWpf(renderer, dataCell.ChildInlines, p);

            var cell = new TableCell(p);

            if (_table.IsUnbordered)
            {
                cell.Padding = new Thickness(0, padding, padding, padding);
                cell.BorderBrush = new SolidColorBrush(Colors.Transparent);
                cell.BorderThickness = new Thickness(0);
            }
            else
            {
                cell.Padding = new Thickness(padding, padding, padding, padding);
                cell.BorderBrush = new SolidColorBrush(Colors.Black);
                cell.BorderThickness = new Thickness(1, 1, 1, 1);
            }

            row.Cells.Add(cell);
        }
    }
}