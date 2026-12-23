// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="CellSmallCenterStyle"/> instances
/// </summary>
public class CellSmallCenterStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly CellSmallCenterStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public CellSmallCenterStyleWpfTextRendererElement(CellSmallCenterStyle cellCenterStyle) : base(cellCenterStyle)
    {
        _style = cellCenterStyle;
        ClassName = "CellSmallCenterStyle";
    }
}