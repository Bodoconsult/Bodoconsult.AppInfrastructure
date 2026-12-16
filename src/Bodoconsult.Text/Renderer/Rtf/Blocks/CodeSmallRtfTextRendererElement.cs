// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Rtf.Blocks;

/// <summary>
/// Rtf rendering element for <see cref="CodeSmall"/> instances
/// </summary>
public class CodeSmallRtfTextRendererElement : RtfTextRendererElementBase
{
    private readonly CodeSmall _code;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallRtfTextRendererElement(CodeSmall code) : base(code)
    {
        _code = code;
        ClassName = code.StyleName;
    }
}