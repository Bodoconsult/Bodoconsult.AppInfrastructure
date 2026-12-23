Release notes for Bodoconsult.Text
==========================

With each release all the repository internal references are updated.

# 1.0.8

-	Using Bodoconsult.App.Abstractions 1.0.8

-	Using Bodoconsult.Pdf 1.0.8

-	Integrated package Bodoconsult.Text.Pdf

-	Improved Large Document Markup Language (LDML) with renderers for PDF, HTML, PlainText, DOCX, RTF 

# 1.0.9

-	Using Bodoconsult.App.Abstractions 1.0.9

-	Using Bodoconsult.Pdf 1.0.9

-   Added background image handling and watermarking to PDF, DOCX and RTF LDML renderer

# 1.0.10

NOT intended for public use

# 1.0.11

-   Better PDB handling

-   Added MarkDownTextFormatter to format simple text based on IStructuredText as Markdown

-   Had to change license to AGPL-3.0-only license due to PdfSharp

-   Migration to Net10

# 1.0.12

-   Renamed DocumentFactoryBase to BaseDocumentFactory

-   Added methods from BaseDocumentFactory to IDocumentFactory

-   Added handling of in-memory images to document renderers: use Image.ImageData property

-   Added methods IDocumentFactory.AddImage(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight), IDocumentFactory.AddFigure(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight) and IDocumentFactory.AddEquation(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight) for handling of in-memory images

-   Added methods BaseDocumentFactory.AddImage(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight), BaseDocumentFactory.AddFigure(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight) and BaseDocumentFactory.AddEquation(string content, MemoryStream imageData, string uri, int originalWidth, int originalHeight) for handling of in-memory images

-   Minor bugfixes for HTML text renderer regarding padding

-   Added Table.TableSize to choose normal table fontsize, small table fontsize or extrasmall table fontsize

-   ParagraphBase based items now support placeholders ??TableCount??, ??NextTableCount??, ??FigureCount??, ??NextFigureCount??, ??EquationCount??, ??NextEquationCount??

-   Add new document blocks to handle tables with normal, small and extrasmall fontsize. Use Table.TableSize property

-   Added new document block for page break. Use PageBreak element.

-   Added IDocumentFactory.AddPageBreak() to add a page break to a document

# ToDos

-   