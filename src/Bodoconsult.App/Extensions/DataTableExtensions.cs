// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Data;

namespace Bodoconsult.App.Extensions;

/// <summary>
/// Extension methods for <see cref="DataTable"/> instances
/// </summary>
public static class DataTableExtensions
{
    /// <param name="table">Current data table</param>
    extension(DataTable table)
    {
        /// <summary>
        /// Enumerate all rows
        /// </summary>
        /// <returns>Enumerable list of rows</returns>
        public IEnumerable<DataRow> EnumerateRows()
        {
            foreach (DataRow row in table.Rows)
            {
                yield return row;
            }
        }

        /// <summary>
        /// Enumerate all colums
        /// </summary>
        /// <returns>Enumerable list of columns</returns>
        public IEnumerable<DataColumn> EnumerateColumns()
        {
            foreach (DataColumn column in table.Columns)
            {
                yield return column;
            }
        }

        /// <summary>
        /// Convert <see cref="DataTable"/> to a generic <see cref="IList{DataRow}"/>
        /// </summary>
        /// <returns>List with <see cref="DataRow"/> objects</returns>
        public IReadOnlyList<DataRow> ToGenericList()
        {
            return
            [
                .. from row in table.AsEnumerable()
                select row
            ];
        }
    }
}
