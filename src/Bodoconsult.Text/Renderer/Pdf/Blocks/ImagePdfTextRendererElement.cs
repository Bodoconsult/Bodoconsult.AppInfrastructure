// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Abstractions.Helpers;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;

namespace Bodoconsult.Text.Renderer.Pdf.Blocks;

/// <summary>
/// PDF rendering element for <see cref="Image"/> instances
/// </summary>
public class ImagePdfTextRendererElement : PdfTextRendererElementBase
{
    private readonly Image _image;

    /// <summary>
    /// Default ctor
    /// </summary>
    public ImagePdfTextRendererElement(Image image) : base(image)
    {
        _image = image;
        ClassName = image.StyleName;
    }

    /// <summary>
    /// Render the element
    /// </summary>
    /// <param name="renderer">Current renderer</param>
    public override void RenderIt(PdfTextDocumentRenderer renderer)
    {
        // Get max height and with for images in twips
        StylesetHelper.GetMaxWidthAndHeightInTwips(renderer.Styleset, out var maxWidth, out var maxHeight);

        StylesetHelper.GetWidthAndHeightInTwips(MeasurementHelper.GetTwipsFromPx(_image.OriginalWidth),
            MeasurementHelper.GetTwipsFromPx(_image.OriginalHeight), maxWidth, maxHeight, out var width, out var height);

        if (_image.ImageData is not null)
        {
            _image.ImageData.Position = 0;
            renderer.PdfDocument.AddImage(_image.ImageData.ToArray(), MeasurementHelper.GetCmFromTwips(width), MeasurementHelper.GetCmFromTwips(height));
        }
        else
        {
            renderer.PdfDocument.AddImage(_image.Uri, MeasurementHelper.GetCmFromTwips(width), MeasurementHelper.GetCmFromTwips(height));
        }
    }
}