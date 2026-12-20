// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using System.Collections.Generic;
using Bodoconsult.Pdf.Interfaces;

namespace Bodoconsult.Pdf.PdfSharp;

/// <summary>
/// A table in PDF
/// </summary>
public class PdfTable
{
    /// <summary>
    /// Caption for the table
    /// </summary>
    public string Caption { get; set; }

    /// <summary>
    /// The name of a bookmark tag to set
    /// </summary>
    public string Tag { get; set; }

    /// <summary>
    /// Columns of the table
    /// </summary>
    public List<PdfColumn> Columns { get;  } = [];

    /// <summary>
    /// Data rows of the table
    /// </summary>
    public List<PdfRow> Rows { get;  } = [];

    ///// <summary>
    ///// The name of the table style. Defaults to table
    ///// </summary>
    //public string TableStyleName { get; set; } = "Table";

    /// <summary>
    /// Legend to be written below the table
    /// </summary>
    public string Legend { get; set; }

    /// <summary>
    /// Heading for the table to be presented before the table
    /// </summary>
    public string Heading { get; set; }

    /// <summary>
    /// Style name for the heading
    /// </summary>
    public string HeadingStyleName { get; set; } = "Normal";

    /// <summary>
    /// Additional info for the table to be presented before the table. Requires to set a value for <see cref="Heading"/> too
    /// </summary>
    public string AdditionalInfos { get; set; }

    /// <summary>
    /// Style name for the additonal info
    /// </summary>
    public string AdditionalInfosStyleName { get; set; } = "Normal";

    /// <summary>
    /// The style to use for the table
    /// </summary>
    public ITypoTableStyle TableStyle { get; set; } = new PdfDefaultTableStyle();

    /// <summary>
    /// Fit the table to the given  page (or text column) width. Default: false
    /// </summary>
    public bool FitToWidth { get; set; }

    /// <summary>
    /// Width of table or 0 to fit to the full available width. Applied only, if <see cref="FitToWidth"/> is set to true
    /// </summary>
    public double Width { get; set; }

    /// <summary>
    /// Is there no header row for the table
    /// </summary>
    public bool IsNoHeader { get; set; }

    /// <summary>
    /// Is the table unbordered?
    /// </summary>
    public bool IsUnbordered { get; set; }

    /// <summary>
    /// The requested size of the table. Defaults to TableSizeEnum.Normal
    /// </summary>
    public PdfTableSizeEnum TableSize { get; set; } = PdfTableSizeEnum.Normal;
}