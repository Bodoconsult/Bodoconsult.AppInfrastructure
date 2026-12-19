// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CellSmallCenterStyle"/> instances
/// </summary>
public class CellSmallCenterStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallCenterStyleRtfTextRendererElement(CellSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellSmallCenterStyle";
    }
}