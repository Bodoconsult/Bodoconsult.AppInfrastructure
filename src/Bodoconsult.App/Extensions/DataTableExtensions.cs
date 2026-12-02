// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Data;

namespace Bodoconsult.App.Extensions;

/// <summary>
/// Extension methods for <see cref="DataTable"/> instances
/// </summary>
public static class DataTableExtensions
{
    /// <summary>
    /// Enumerate all rows
    /// </summary>
    /// <param name="table">Current data table</param>
    /// <returns>Enumerable list of rows</returns>
    public static IEnumerable<DataRow> EnumerateRows(this DataTable table)
    {
        foreach (DataRow row in table.Rows)
        {
            yield return row;
        }
    }

    /// <summary>
    /// Enumerate all colums
    /// </summary>
    /// <param name="table">Current data table</param>
    /// <returns>Enumerable list of columns</returns>
    public static IEnumerable<DataColumn> EnumerateColumns(this DataTable table)
    {
        foreach (DataColumn column in table.Columns)
        {
            yield return column;
        }
    }

    /// <summary>
    /// Convert <see cref="DataTable"/> to a generic <see cref="IList{DataRow}"/>
    /// </summary>
    /// <param name="datatable">data table to convert</param>
    /// <returns>List with <see cref="DataRow"/> objects</returns>
    public static IReadOnlyList<DataRow> ToGenericList(this DataTable datatable)
    {
        return
        [
            .. from row in datatable.AsEnumerable()
            select row
        ];
    }
}
