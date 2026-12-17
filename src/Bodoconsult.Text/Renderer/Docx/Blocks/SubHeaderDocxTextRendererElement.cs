// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Docx.Blocks;

/// <summary>
/// Docx rendering element for <see cref="SubHeader"/> instances
/// </summary>
public class SubHeaderDocxTextRendererElement : ParagraphDocxTextRendererElementBase
{
    private readonly SubHeader _subHeader;

    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderDocxTextRendererElement(SubHeader subHeader) : base(subHeader)
    {
        _subHeader = subHeader;
        ClassName = subHeader.StyleName;
    }
}