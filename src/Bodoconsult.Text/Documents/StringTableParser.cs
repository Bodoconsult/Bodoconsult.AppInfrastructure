// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Helper class to parse a string[,] instance in a LDML <see cref="Table"/> instance
/// </summary>
public class StringTableParser
{
    private int _numberOfColumns;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="dataTable">Current <see cref="DataTable"/> to parse</param>
    public StringTableParser(string[,] dataTable)
    {
        DataTable = dataTable ?? throw new ArgumentNullException(nameof(dataTable));
        Table = new Table();
    }

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="dataTable">Current string[,] to parse</param>
    /// <param name="legend"></param>
    public StringTableParser(string[,] dataTable, string legend)
    {
        DataTable = dataTable ?? throw new ArgumentNullException(nameof(dataTable));
        Table = new Table(legend);
    }

    /// <summary>
    /// Current <see cref="DataTable"/> to parse
    /// </summary>
    public string[,] DataTable { get; }

    /// <summary>
    /// The <see cref="Table"/> instance as result
    /// </summary>
    public Table Table { get; set; }

    /// <summary>
    /// Parse the columns of the data table
    /// </summary>
    public void ParseColumns()
    {
        _numberOfColumns = DataTable .GetLength(1);

        for (var x = 0; x < _numberOfColumns; x++)
        {
            var columnName = DataTable[0, x];

            var col = new Column
            {
                Name = columnName,
                DataType = typeof(string),
                Format = null,
                Parent = Table
            };

            Table.AddBlock(col);
        }
    }

    /// <summary>
    /// Parse the columns of the data table
    /// </summary>
    public void ParseRows()
    {
        for (var row = 1; row < DataTable.GetLength(0); row++)
        {
            var newRow = new Row();

            for (var column = 0; column < _numberOfColumns; column++)
            {
                var value = DataTable[row, column];

                var cell = new Cell(value)
                {
                    Parent = newRow
                };

                newRow.AddBlock(cell);
            }

            newRow.Parent = Table;

            Table.AddBlock(newRow);
        }
    }
}