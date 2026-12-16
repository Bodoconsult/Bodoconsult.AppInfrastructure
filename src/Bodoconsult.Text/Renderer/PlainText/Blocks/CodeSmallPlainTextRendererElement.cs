// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.PlainText;

/// <summary>
/// Text rendering element for <see cref="CodeSmall"/> instances
/// </summary>
public class CodeSmallPlainTextRendererElement : ParagraphBasePlainTextRendererElement
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallPlainTextRendererElement(CodeSmall code)
    {
        Paragraph = code;
    }
}