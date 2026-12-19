// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="TableHeaderExtraSmallRightStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallRightStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallRightStyleRtfTextRendererElement(TableHeaderExtraSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderExtraSmallRightStyle";
    }
}