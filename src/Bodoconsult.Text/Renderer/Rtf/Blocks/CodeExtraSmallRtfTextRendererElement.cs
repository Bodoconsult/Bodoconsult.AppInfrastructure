// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Blocks;

/// <summary>
/// Rtf rendering element for <see cref="CodeExtraSmall"/> instances
/// </summary>
public class CodeExtraSmallRtfTextRendererElement : RtfTextRendererElementBase
{
    private readonly CodeExtraSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallRtfTextRendererElement(CodeExtraSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}