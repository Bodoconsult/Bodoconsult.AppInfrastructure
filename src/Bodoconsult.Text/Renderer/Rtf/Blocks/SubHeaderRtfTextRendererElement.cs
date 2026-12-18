// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Blocks;

/// <summary>
/// Rtf rendering element for <see cref="SubHeader"/> instances
/// </summary>
public class SubHeaderRtfTextRendererElement : RtfTextRendererElementBase
{
    private readonly SubHeader _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderRtfTextRendererElement(SubHeader style) : base(style)
    {
        _style = style;
        ClassName = style.StyleName;
    }
}