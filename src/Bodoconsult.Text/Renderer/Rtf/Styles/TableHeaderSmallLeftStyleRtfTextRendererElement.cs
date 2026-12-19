// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="TableHeaderSmallLeftStyle"/> instances
/// </summary>
public class TableHeaderSmallLeftStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderSmallLeftStyleRtfTextRendererElement(TableHeaderSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderSmallLeftStyle";
    }
}