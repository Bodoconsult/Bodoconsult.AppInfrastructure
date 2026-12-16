// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CodeExtraSmallStyle"/> instances
/// </summary>
public class CodeExtraSmallStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallStyleRtfTextRendererElement(CodeExtraSmallStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}