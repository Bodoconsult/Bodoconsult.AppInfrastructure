// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// Text rendering element for <see cref="SubHeader"/> instances
/// </summary>
public class SubHeaderPlainTextRendererElement : ParagraphBasePlainTextRendererElement
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderPlainTextRendererElement(SubHeader subHeader)
    {
        Paragraph = subHeader;
    }
}