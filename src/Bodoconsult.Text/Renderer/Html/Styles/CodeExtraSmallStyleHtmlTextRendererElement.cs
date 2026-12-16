// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html.Styles;

/// <summary>
/// HTML rendering element for <see cref="CodeExtraSmallStyle"/> instances
/// </summary>
public class CodeExtraSmallStyleHtmlTextRendererElement : HtmlParagraphStyleTextRendererElementBase
{
    private readonly CodeExtraSmallStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallStyleHtmlTextRendererElement(CodeExtraSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = "CodeExtraSmallStyle";
    }
}