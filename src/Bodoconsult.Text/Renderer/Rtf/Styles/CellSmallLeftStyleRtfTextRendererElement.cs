// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CellSmallLeftStyle"/> instances
/// </summary>
public class CellSmallLeftStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallLeftStyleRtfTextRendererElement(CellSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellSmallLeftStyle";
    }
}