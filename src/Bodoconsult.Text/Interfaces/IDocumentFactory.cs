// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Text.Documents;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;

namespace Bodoconsult.Text.Interfaces;

/// <summary>
/// interface for document builder instances
/// </summary>
public interface IDocumentFactory
{
    /// <summary>
    /// Current LDML document
    /// </summary>
    Document Document { get; }

    /// <summary>
    /// Load existing document metadata and replace the existing one
    /// </summary>
    /// <param name="documentMetaData">Document metadata</param>
    void LoadDocumentMetaData(DocumentMetaData documentMetaData);

    /// <summary>
    /// Load a styleset and replace the existing one
    /// </summary>
    /// <param name="styleset">Styleset to load</param>
    void LoadStyleset(Styleset styleset);

    /// <summary>
    /// Load the styleset and the metadata to the document and create a default section "Body"
    /// </summary>
    void PrepareTheDocument();

    /// <summary>
    /// Create the full document. Implement all logic needed to create the full document you want to get
    /// </summary>
    void CreateDocument();

    /// <summary>
    /// Create a new section in the document
    /// </summary>
    /// <param name="sectionName">Name of the new section</param>
    Section CreateNewSection(string sectionName);

    /// <summary>
    /// Add a heading of a certain heading level
    /// </summary>
    /// <param name="content">Content</param>
    /// <param name="headingLevel">Heading level</param>
    void AddHeading(HeadingLevel headingLevel, string content);

    /// <summary>
    /// Add a paragraph to a document
    /// </summary>
    /// <param name="paragraphType">Paragraph type</param>
    /// <param name="content">Content</param>
    /// <param name="source">Source for citation</param>
    /// <exception cref="ArgumentOutOfRangeException">Paragraph type not found</exception>
    void AddParagraph(ParagraphType paragraphType, string content, string source = null);

    /// <summary>
    /// Add a list
    /// </summary>
    /// <param name="list">List items</param>
    /// <param name="listStyle">List style</param>
    void AddList(List<string> list, ListStyleTypeEnum listStyle);

    /// <summary>
    /// Add an image
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    void AddImage(string content, string uri, int originalWidth, int originalHeight);

    /// <summary>
    /// Add an image
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="imageData">Memory stream with the image data</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    void AddImage(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight);

    /// <summary>
    /// Add a figure
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    Figure AddFigure(string content, string uri, int originalWidth, int originalHeight);

    /// <summary>
    /// Add a figure
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="imageData">Memory stream with the image data</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    Figure AddFigure(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight);

    /// <summary>
    /// Add an equation
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    Equation AddEquation(string content, string uri, int originalWidth, int originalHeight);

    /// <summary>
    /// Add an equation
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="imageData">Memory stream with the image data</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    Equation AddEquation(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight);

    /// <summary>
    /// Add a table with header and border
    /// </summary>
    /// <param name="table">Table to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <returns>Table object for further formatting if required</returns>
    Table AddTable(DataTable table, string legend);

    /// <summary>
    /// Add a table
    /// </summary>
    /// <param name="table">Table to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <param name="isNoHeader">Is there no header row for the table?</param>
    /// <param name="isUnbordered">Is the table unbordered?</param>
    /// <returns>Table object for further formatting if required</returns>
    Table AddTable(DataTable table, string legend, bool isNoHeader, bool isUnbordered);

    /// <summary>
    /// Add a table
    /// </summary>
    /// <param name="data">2-dimensional string array with table data to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <returns>Table object for further formatting if required</returns>
    Table AddTable(string[,] data, string legend);

    /// <summary>
    /// Add a table
    /// </summary>
    /// <param name="data">2-dimensional string array with table data to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <param name="isNoHeader">Is there no header row for the table?</param>
    /// <param name="isUnbordered">Is the table unbordered?</param>
    /// <returns>Table object for further formatting if required</returns>
    Table AddTable(string[,] data, string legend, bool isNoHeader, bool isUnbordered);
}