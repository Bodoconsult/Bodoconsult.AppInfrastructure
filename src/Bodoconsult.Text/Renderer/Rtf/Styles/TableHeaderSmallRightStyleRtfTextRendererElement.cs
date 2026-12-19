// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="TableHeaderSmallRightStyle"/> instances
/// </summary>
public class TableHeaderSmallRightStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallRightStyleRtfTextRendererElement(TableHeaderSmallRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderSmallRightStyle";
    }
}