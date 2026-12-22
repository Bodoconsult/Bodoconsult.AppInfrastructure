// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Pdf.Blocks;

/// <summary>
/// PDF rendering element for <see cref="List"/> instances
/// </summary>
public class ListPdfTextRendererElement : PdfTextRendererElementBase
{
    private readonly List _list;

    /// <summary>
    /// Default ctor
    /// </summary>
    public ListPdfTextRendererElement(List list) : base(list)
    {
        _list = list;
        ClassName = list.StyleName;

        LocalCss = list.ListStyleType switch
        {
            ListStyleType.Disc => "list-style-type: disc",
            ListStyleType.Circle => "list-style-type: circle",
            ListStyleType.Square => "list-style-type: square",
            ListStyleType.Customized => $"list-style-type: '{_list.ListStyleTypeChar}'",
            ListStyleType.Decimal => "list-style-type: decimal",
            ListStyleType.DecimalLeadingZero => "list-style-type: decimal-leading-zero",
            ListStyleType.UpperRoman => "list-style-type: upper-roman",
            ListStyleType.LowerRoman => "list-style-type: lower-roman",
            ListStyleType.UpperLatin => "list-style-type: upper-latin",
            ListStyleType.LowerLatin => "list-style-type: lower-latin",
            _ => throw new ArgumentOutOfRangeException()
        };
    }
}