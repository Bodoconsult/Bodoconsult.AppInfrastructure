// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="CodeSmall"/> instances
/// </summary>
public class CodeSmallHtmlTextRendererElement : HtmlTextRendererElementBase
{
    private readonly CodeSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallHtmlTextRendererElement(CodeSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}