// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// Text rendering element for <see cref="CodeExtraSmall"/> instances
/// </summary>
public class CodeExtraSmallPlainTextRendererElement : ParagraphBasePlainTextRendererElement
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallPlainTextRendererElement(CodeExtraSmall code)
    {
        Paragraph = code;
    }
}