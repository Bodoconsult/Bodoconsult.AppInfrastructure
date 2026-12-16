// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="CodeExtraSmall"/> instances
/// </summary>
public class CodeExtraSmallHtmlTextRendererElement : HtmlTextRendererElementBase
{
    private readonly CodeExtraSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallHtmlTextRendererElement(CodeExtraSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}