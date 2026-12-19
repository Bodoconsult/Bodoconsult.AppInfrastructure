// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CellExtraSmallCenterStyle"/> instances
/// </summary>
public class CellExtraSmallCenterStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallCenterStyleRtfTextRendererElement(CellExtraSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellExtraSmallCenterStyle";
    }
}