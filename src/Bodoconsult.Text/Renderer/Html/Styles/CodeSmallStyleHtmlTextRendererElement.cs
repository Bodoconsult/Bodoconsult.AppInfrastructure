// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CodeStyle"/> instances
/// </summary>
public class CodeSmallStyleHtmlTextRendererElement : HtmlParagraphStyleTextRendererElementBase
{
    private readonly CodeSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallStyleHtmlTextRendererElement(CodeSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = "CodeSmallStyle";
    }
}