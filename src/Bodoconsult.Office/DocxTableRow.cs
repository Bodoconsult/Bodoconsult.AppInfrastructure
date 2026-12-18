// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Office;

/// <summary>
/// Row data of a DOCX table row
/// </summary>
public class DocxTableRow
{
    /// <summary>
    ///  The list of cells in the row
    /// </summary>
    public List<DocxTableCell> Cells { get; set; } = [];

    /// <summary>
    /// Is the row a header row?
    /// </summary>
    public bool IsHeaderRow { get; set; }

    /// <summary>
    /// Is the table unbordered?
    /// </summary>
    public bool IsUnbordered { get; set; }
}