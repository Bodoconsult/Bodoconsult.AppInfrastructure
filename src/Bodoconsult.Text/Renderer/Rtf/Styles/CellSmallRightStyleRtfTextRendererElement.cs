// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CellSmallRightStyle"/> instances
/// </summary>
public class CellSmallRightStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallRightStyleRtfTextRendererElement(CellSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellSmallRightStyle";
    }
}