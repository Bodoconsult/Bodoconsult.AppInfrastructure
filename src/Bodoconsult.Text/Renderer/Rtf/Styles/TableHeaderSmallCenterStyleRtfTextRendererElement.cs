// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="TableHeaderSmallCenterStyle"/> instances
/// </summary>
public class TableHeaderSmallCenterStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallCenterStyleRtfTextRendererElement(TableHeaderSmallCenterStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderSmallCenterStyle";
    }
}