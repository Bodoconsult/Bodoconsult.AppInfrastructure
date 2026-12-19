// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="CellExtraSmallRightStyle"/> instances
/// </summary>
public class CellExtraSmallRightStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallRightStyleRtfTextRendererElement(CellExtraSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "CellExtraSmallRightStyle";
    }
}