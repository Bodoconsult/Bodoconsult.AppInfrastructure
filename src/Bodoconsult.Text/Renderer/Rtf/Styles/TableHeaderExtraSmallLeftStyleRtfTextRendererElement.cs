// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Styles;

/// <summary>
/// Rtf rendering element for <see cref="TableHeaderExtraSmallLeftStyle"/> instances
/// </summary>
public class TableHeaderExtraSmallLeftStyleRtfTextRendererElement : RtfParagraphStyleTextRendererElementBase
{
    private readonly ParagraphStyleBase _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallLeftStyleRtfTextRendererElement(TableHeaderExtraSmallLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderExtraSmallLeftStyle";
    }
}