// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="SubHeaderStyle"/> instances
/// </summary>
public class SubHeaderStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderStyleRtfTextRendererElement(SubHeaderStyle style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}