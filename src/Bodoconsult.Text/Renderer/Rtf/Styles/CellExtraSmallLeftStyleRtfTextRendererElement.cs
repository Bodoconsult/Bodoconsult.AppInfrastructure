// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CellExtraSmallLeftStyle"/> instances
/// </summary>
public class CellExtraSmallLeftStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallLeftStyleRtfTextRendererElement(CellExtraSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellExtraSmallLeftStyle";
    }
}