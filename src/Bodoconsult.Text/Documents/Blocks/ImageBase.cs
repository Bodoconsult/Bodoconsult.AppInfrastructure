// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.IO;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Base class for image blocks
/// </summary>
public abstract class ImageBase: ParagraphBase
{
    /// <summary>
    /// URL of the image. Local file path, UNC path or a web link. If <see cref="ImageData"/> is set, <see cref="Uri"/> is only used to get the extension of the file as image format
    /// </summary>
    public string Uri { get; set; }

    /// <summary>
    /// Original width in pixels px
    /// </summary>
    public int OriginalWidth { get; set; }

    /// <summary>
    /// Original height in pixels px
    /// </summary>
    public int OriginalHeight { get; set; }

    /// <summary>
    /// A MemoryStream holding the image bytes. If <see cref="ImageData"/> is set, set a dummy value for <see cref="Uri"/> as it is used to get the extension of the file as image format
    /// </summary>
    public MemoryStream ImageData { get; set; }
}