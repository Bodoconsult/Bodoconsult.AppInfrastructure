// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="TableHeaderExtraSmallCenterStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallCenterStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallCenterStyleRtfTextRendererElement(TableHeaderExtraSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderExtraSmallCenterStyle";
    }
}