// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Text.Extensions;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Interfaces;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using Bodoconsult.App.Abstractions.Delegates;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Base class for <see cref="Document"/> based documents like documents etc.
/// </summary>
public abstract class BaseDocumentFactory : IDocumentFactory
{
    /// <summary>
    /// Default ctor
    /// </summary>
    protected BaseDocumentFactory()
    {
        Document = new Document();
    }

    /// <summary>
    /// Ctor to provide a predefined document as base for the document
    /// </summary>
    /// <param name="document"></param>
    protected BaseDocumentFactory(Document document)
    {
        Document = document;
    }

    /// <summary>
    /// Metadata to use for the document
    /// </summary>
    public DocumentMetaData DocumentMetaData { get; private set; } = new();

    /// <summary>
    /// Styleset to use for the document
    /// </summary>
    public Styleset Styleset { get; private set; } = StylesetHelper.CreateDefaultStyleset();

    /// <summary>
    /// Delegate for getting an image as byte array from a resource
    /// </summary>
    public ImageFromResourceDelegate ImageFromResourceDelegate { get; set; } = _ => [];

    /// <summary>
    /// Current LDML document
    /// </summary>
    public Document Document { get; }

    /// <summary>
    /// Current section to add content to
    /// </summary>
    public Section CurrentSection { get; protected set; }

    /// <summary>
    /// Load existing document metadata and replace the existing one
    /// </summary>
    /// <param name="documentMetaData">Document metadata</param>
    public void LoadDocumentMetaData(DocumentMetaData documentMetaData)
    {
        DocumentMetaData = documentMetaData;
    }

    /// <summary>
    /// Load a styleset and replace the existing one
    /// </summary>
    /// <param name="styleset">Styleset to load</param>
    public void LoadStyleset(Styleset styleset)
    {
        Styleset = styleset;
    }

    /// <summary>
    /// Load the styleset and the metadata to the document and create a default section "Body"
    /// </summary>
    public void PrepareTheDocument()
    {
        Document.AddBlock(DocumentMetaData);
        Document.AddBlock(Styleset);

        Document.AddBaseSections();

        var section = CreateNewSection("Body");
        section.IsRestartPageNumberingRequired = true;
    }

    /// <summary>
    /// Create a new section in the document
    /// </summary>
    /// <param name="sectionName">Name of the new section</param>
    public Section CreateNewSection(string sectionName)
    {
        var section = new Section
        {
            Name = sectionName
        };
        Document.AddBlock(section);
        CurrentSection = section;
        return section;
    }

    /// <summary>
    /// Add a heading of a certain heading level
    /// </summary>
    /// <param name="content">Content</param>
    /// <param name="headingLevel">Heading level</param>
    public void AddHeading(HeadingLevel headingLevel, string content)
    {
        switch (headingLevel)
        {
            case HeadingLevel.Level1:
                CurrentSection.AddBlock(new Heading1(content));
                break;
            case HeadingLevel.Level2:
                CurrentSection.AddBlock(new Heading2(content));
                break;
            case HeadingLevel.Level3:
                CurrentSection.AddBlock(new Heading3(content));
                break;
            case HeadingLevel.Level4:
                CurrentSection.AddBlock(new Heading4(content));
                break;
            case HeadingLevel.Level5:
                CurrentSection.AddBlock(new Heading5(content));
                break;
            default:
                throw new ArgumentOutOfRangeException(nameof(headingLevel), headingLevel, null);
        }
    }

    /// <summary>
    /// Add a paragraph to a document
    /// </summary>
    /// <param name="paragraphType">Paragraph type</param>
    /// <param name="content">Content</param>
    /// <param name="source">Source for citation</param>
    /// <exception cref="ArgumentOutOfRangeException">Paragraph type not found</exception>
    public void AddParagraph(ParagraphType paragraphType, string content, string source = null)
    {
        switch (paragraphType)
        {
            case ParagraphType.Paragraph:
                CurrentSection.AddBlock(new Paragraph(content));
                break;
            case ParagraphType.ParagraphCenter:
                CurrentSection.AddBlock(new ParagraphCenter(content));
                break;
            case ParagraphType.ParagraphRight:
                CurrentSection.AddBlock(new ParagraphRight(content));
                break;
            case ParagraphType.ParagraphJustify:
                CurrentSection.AddBlock(new ParagraphJustify(content));
                break;
            case ParagraphType.Citation:
                CurrentSection.AddBlock(new Citation(content)
                {
                    Source = source
                });
                break;
            case ParagraphType.Code:
                CurrentSection.AddBlock(new Code(content));
                break;
            case ParagraphType.CodeSmall:
                CurrentSection.AddBlock(new CodeSmall(content));
                break;
            case ParagraphType.CodeExtraSmall:
                CurrentSection.AddBlock(new CodeExtraSmall(content));
                break;
            case ParagraphType.Info:
                CurrentSection.AddBlock(new Info(content));
                break;
            case ParagraphType.Warning:
                CurrentSection.AddBlock(new Warning(content));
                break;
            case ParagraphType.Error:
                CurrentSection.AddBlock(new Error(content));
                break;
            case ParagraphType.Title:
                CurrentSection.AddBlock(new Title(content));
                break;
            case ParagraphType.SubTitle:
                CurrentSection.AddBlock(new Subtitle(content));
                break;
            case ParagraphType.SectionTitle:
                CurrentSection.AddBlock(new SectionTitle(content));
                break;
            case ParagraphType.SectionSubtitle:
                CurrentSection.AddBlock(new SectionSubtitle(content));
                break;
            case ParagraphType.SubHeader:
                CurrentSection.AddBlock(new SubHeader(content));
                break;
            default:
                throw new ArgumentOutOfRangeException(nameof(paragraphType), paragraphType, null);
        }
    }

    /// <summary>
    /// Add a text block containing tags like p and image
    /// </summary>
    /// <param name="paragraphType">Type of paragraph to use</param>
    /// <param name="textblock">Text block to insert in the document</param>
    /// <example>
    /// &gt;P&lt;Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut 
    /// labore et dolore magna aliquyam erat, sed diam voluptua.&gt;/P&lt;&gt;Image src=\"c:\\temp\\charts3d.jpg\" /&lt;&gt;P&lt;At vero 
    /// eos et accusam et justo duo dolores et ea rebum. Stet clita kasd gubergren.&gt;/P&lt;
    /// </example>
    public void AddTextblock(ParagraphType paragraphType, string textblock)
    {
        if (string.IsNullOrEmpty(textblock))
        {
            return;
        }

        //if (content.Contains("<Paragraph"))
        //{
        //    AddXamlTextblock(content);
        //    return;
        //}


        var blocks = GetBlocks(textblock);

        foreach (var block in blocks)
        {
            var block1 = block.Trim().Replace("\r", string.Empty).Replace("\n", string.Empty);

            if (string.IsNullOrEmpty(block1)) continue;

            //if (block1.StartsWith("<P>"))
            //{
            //    AddContent(block1.Replace("<P>", string.Empty).Trim());
            //    continue;
            //}

            

            if (block1.StartsWith("<H1>"))
            {
                AddHeading(HeadingLevel.Level1 , block1.Replace("<H1>", string.Empty).Trim());
                continue;
            }

            if (block1.StartsWith("<H2>"))
            {
                AddHeading(HeadingLevel.Level2, block1.Replace("<H2>", string.Empty).Trim());
                continue;
            }

            //if (!block1.StartsWith("<Image"))
            //{
            //    AddContent(block1, styleName);
            //    continue;
            //}



            //var source = GetTag(block1, "src=");

            //var title = GetTag(block1, "title=");

            //var widthTag = GetTag(block1, "width=");

            //var heightTag = GetTag(block1, "height=");

            //var width = 0;

            //if (!string.IsNullOrEmpty(widthTag))
            //{
            //    width = Convert.ToInt32(widthTag);
            //}

            //var height = 0;

            //if (!string.IsNullOrEmpty(heightTag))
            //{
            //    height = Convert.ToInt32(heightTag);
            //}

            //if (!string.IsNullOrEmpty(title))
            //{
            //    if (width > 0 || height > 0)
            //    {
            //        AddFigure(source, title, width, height);
            //    }
            //    else
            //    {
            //        AddFigure(source, title);
            //    }
            //}
            //else
            //{
            //    if (width > 0 || height > 0)
            //    {
            //        AddImage(source, width, height);
            //    }
            //    else
            //    {
            //        AddImage(source);
            //    }
            //}
        }
    }

    /// <summary>
    /// Get blocks from a textblock
    /// </summary>
    /// <param name="textblock">Current blocks</param>
    /// <returns></returns>
    public static string[] GetBlocks(string textblock)
    {
        // Clean block marker
        textblock = textblock.Replace("<p>", "??Block??<P>", StringComparison.OrdinalIgnoreCase)
            .Replace("<h1>", "??Block??<H1>", StringComparison.OrdinalIgnoreCase)
            .Replace("<h2>", "??Block??<H2>", StringComparison.OrdinalIgnoreCase)
            //.Replace("</h1>", "</H1>", StringComparison.OrdinalIgnoreCase)
            //.Replace("</h2>", "</H2>", StringComparison.OrdinalIgnoreCase)
            //.Replace("</p>", "</P>", StringComparison.OrdinalIgnoreCase)
            .Replace("<image", "??Block??<Image", StringComparison.OrdinalIgnoreCase)
            .Replace("</H2>", string.Empty, StringComparison.OrdinalIgnoreCase)
            .Replace("</H1>", string.Empty, StringComparison.OrdinalIgnoreCase)
            .Replace("</P>", string.Empty, StringComparison.OrdinalIgnoreCase);

        // Check for images as block
        var imageIndex = textblock.IndexOf("<Image", StringComparison.OrdinalIgnoreCase);

        while (imageIndex > 0)
        {
            var endIndex = textblock.IndexOf("/>", imageIndex, StringComparison.OrdinalIgnoreCase);

            var leftPart = textblock[..endIndex];
            var rightPart = textblock.Substring(endIndex + 2, textblock.Length - endIndex - 2);

            // Check first block in case of now tags at all
            if (rightPart.Length >0 && !rightPart.StartsWith("??block", StringComparison.OrdinalIgnoreCase))
            {
                rightPart = $"<P>{rightPart}";
            }

            textblock = $"{leftPart}??Block??{rightPart}";

            imageIndex = textblock.IndexOf("<Image", imageIndex + 10, StringComparison.OrdinalIgnoreCase);
        }

        // Now get blocks
        var blocks = textblock.Split(["??Block??"], StringSplitOptions.RemoveEmptyEntries);

        // Check first block in case of now tags at all
        if (blocks.Length == 1 && !blocks[0].StartsWith("??block", StringComparison.OrdinalIgnoreCase))
        {
            blocks[0] = $"<P>{blocks[0]}";
        }

        return blocks;
    }

    private void AddContent(string content, string styleName)
    {
        if (string.IsNullOrEmpty(content) || string.IsNullOrEmpty(styleName))
        {
            return;
        }


        //    var paragraph = CheckContent(content, prefix);
        //    paragraph.BreakPageBefore = _isPageBreak;
        //    //paragraph.TextIndent = TextIndent;
        //    paragraph.Style = style;
        //    CurrentSection.Blocks.Add(paragraph);
        //    _isPageBreak = false;
        //});
    }

    /// <summary>
    /// Add a list
    /// </summary>
    /// <param name="list">List items</param>
    /// <param name="listStyle">List style</param>
    public void AddList(List<string> list, ListStyleType listStyle)
    {
        var block = new List();

        foreach (var item in list)
        {
            var listItem = new ListItem(item);
            block.AddBlock(listItem);
        }

        CurrentSection.AddBlock(block);
    }

    /// <summary>
    /// Add an image
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="uri">URI of the equation image. If the URI starts with resx:, the <see cref="IDocumentFactory.ImageFromResourceDelegate"/> is called to fetch the image as byte array from resources</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    public void AddImage(string content, string uri, int originalWidth, int originalHeight)
    {
        Image result;

        if (uri.StartsWith("resx:", StringComparison.OrdinalIgnoreCase))
        {
            ArgumentNullException.ThrowIfNull(ImageFromResourceDelegate);

            var image = ImageFromResourceDelegate.Invoke(uri[5..]);

            if (image.Length == 0)
            {
                throw new ArgumentException("ImageData from resource not valid due to to length 0");
            }

            result = new Image(content, uri)
            {
                OriginalWidth = originalWidth,
                OriginalHeight = originalHeight,
                ImageData = new MemoryStream( image)
            };
            CurrentSection.AddBlock(result);

            return;
        }
        
        result = new Image(content, uri)
        {
            OriginalWidth = originalWidth,
            OriginalHeight = originalHeight
        };
        CurrentSection.AddBlock(result);
    }

    /// <summary>
    /// Add an image
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="imageData">Memory stream with the image data</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    public void AddImage(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight)
    {
        var result = new Image(content, uri)
        {
            OriginalWidth = originalWidth,
            OriginalHeight = originalHeight,
            ImageData = imageData
        };
        CurrentSection.AddBlock(result);
    }

    /// <summary>
    /// Add a figure
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="uri">URI of the equation image. If the URI starts with resx:, the <see cref="IDocumentFactory.ImageFromResourceDelegate"/> is called to fetch the image as byte array from resources</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    public Figure AddFigure(string content, string uri, int originalWidth, int originalHeight)
    {
        Figure result;

        if (uri.StartsWith("resx:", StringComparison.OrdinalIgnoreCase))
        {
            ArgumentNullException.ThrowIfNull(ImageFromResourceDelegate);

            var image = ImageFromResourceDelegate.Invoke(uri[5..]);

            if (image.Length == 0)
            {
                throw new ArgumentException("ImageData from resource not valid due to to length 0");
            }

            result = new Figure(content, uri)
            {
                OriginalWidth = originalWidth,
                OriginalHeight = originalHeight,
                ImageData = new MemoryStream(image)
            };
            CurrentSection.AddBlock(result);

            return result;
        }
        
        result = new Figure(content, uri)
        {
            OriginalWidth = originalWidth,
            OriginalHeight = originalHeight
        };
        CurrentSection.AddBlock(result);
        return result;
    }

    /// <summary>
    /// Add a figure
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="imageData">Memory stream with the image data</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    public Figure AddFigure(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight)
    {
        var result = new Figure(content, uri)
        {
            OriginalWidth = originalWidth,
            OriginalHeight = originalHeight,
            ImageData = imageData
        };
        CurrentSection.AddBlock(result);
        return result;
    }


    /// <summary>
    /// Add an equation
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="uri">URI of the equation image. If the URI starts with resx:, the <see cref="IDocumentFactory.ImageFromResourceDelegate"/> is called to fetch the image as byte array from resources</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    public Equation AddEquation(string content, string uri, int originalWidth, int originalHeight)
    {
        Equation result;

        if (uri.StartsWith("resx:", StringComparison.OrdinalIgnoreCase))
        {
            ArgumentNullException.ThrowIfNull(ImageFromResourceDelegate);

            var image = ImageFromResourceDelegate.Invoke(uri[5..]);

            if (image.Length == 0)
            {
                throw new ArgumentException("ImageData from resource not valid due to to length 0");
            }

            result = new Equation(content, uri)
            {
                OriginalWidth = originalWidth,
                OriginalHeight = originalHeight,
                ImageData = new MemoryStream(image)
            };
            CurrentSection.AddBlock(result);

            return result;
        }

        result = new Equation(content, uri)
        {
            OriginalWidth = originalWidth,
            OriginalHeight = originalHeight
        };
        CurrentSection.AddBlock(result);
        return result;
    }

    /// <summary>
    /// Add an equation
    /// </summary>
    /// <param name="content">Title of the equation</param>
    /// <param name="imageData">Memory stream with the image data</param>
    /// <param name="uri">URI of the equation image</param>
    /// <param name="originalWidth">Original image width</param>
    /// <param name="originalHeight">Original image height</param>
    /// <returns>Equation instance for setting enhanced properties</returns>
    public Equation AddEquation(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight)
    {
        var result = new Equation(content, uri)
        {
            OriginalWidth = originalWidth,
            OriginalHeight = originalHeight,
            ImageData = imageData
        };
        CurrentSection.AddBlock(result);
        return result;
    }

    /// <summary>
    /// Add a table with header and border
    /// </summary>
    /// <param name="table">Table to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <returns>Table object for further formatting if required</returns>
    public Table AddTable(DataTable table, string legend)
    {
        return AddTable(table, legend, false, false);
    }

    /// <summary>
    /// Add a table
    /// </summary>
    /// <param name="table">Table to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <param name="isNoHeader">Is there no header row for the table?</param>
    /// <param name="isUnbordered">Is the table unbordered?</param>
    /// <returns>Table object for further formatting if required</returns>
    public Table AddTable(DataTable table, string legend, bool isNoHeader, bool isUnbordered)
    {
        var dtp = new DataTableParser(table);
        dtp.ParseColumns();
        dtp.ParseRows();

        ElementContentParser.Parse(legend, dtp.Table);

        CurrentSection.AddBlock(dtp.Table);

        if (isUnbordered)
        {
            dtp.Table.IsUnbordered = true;
        }

        if (isNoHeader)
        {
            dtp.Table.IsNoHeader = true;
        }

        return dtp.Table;
    }

    /// <summary>
    /// Add a table
    /// </summary>
    /// <param name="data">2-dimensional string array with table data to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <returns>Table object for further formatting if required</returns>
    public Table AddTable(string[,] data, string legend)
    {
        return AddTable(data, legend, false, false);
    }

    /// <summary>
    /// Add a table
    /// </summary>
    /// <param name="data">2-dimensional string array with table data to add</param>
    /// <param name="legend">Legend for the table</param>
    /// <param name="isNoHeader">Is there no header row for the table?</param>
    /// <param name="isUnbordered">Is the table unbordered?</param>
    /// <returns>Table object for further formatting if required</returns>
    public Table AddTable(string[,] data, string legend, bool isNoHeader, bool isUnbordered)
    {
        var dtp = new StringTableParser(data);
        dtp.ParseColumns();
        dtp.ParseRows();

        ElementContentParser.Parse(legend, dtp.Table);

        CurrentSection.AddBlock(dtp.Table);

        if (isUnbordered)
        {
            dtp.Table.IsUnbordered = true;
        }

        if (isNoHeader)
        {
            dtp.Table.IsNoHeader = true;
        }

        return dtp.Table;
    }

    /// <summary>
    /// Add a page break
    /// </summary>
    public void AddPageBreak()
    {
        CurrentSection.AddBlock(new PageBreak());
    }

    /// <summary>
    /// Add a title
    /// </summary>
    /// <param name="content">Content</param>
    public void AddTitle(string content)
    {
        AddParagraph(ParagraphType.Title, content);
    }

    /// <summary>
    /// Add a subtitle
    /// </summary>
    /// <param name="content">Content</param>
    public void AddSubTitle(string content)
    {
        AddParagraph(ParagraphType.SubTitle, content);
    }

    /// <summary>
    /// Create the full document. Implement all logic needed to create the full document you want to get
    /// </summary>
    public virtual void CreateDocument()
    {
        throw new NotSupportedException("Override this method in your derived document factory class");
    }
}