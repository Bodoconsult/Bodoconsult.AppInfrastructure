// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Text.Documents;

namespace Bodoconsult.Text.Renderer.Html;

/// <summary>
/// HTML rendering element for <see cref="List"/> instances
/// </summary>
public class ListHtmlTextRendererElement : HtmlTextRendererElementBase
{
    private readonly List _list;

    /// <summary>
    /// Default ctor
    /// </summary>
    public ListHtmlTextRendererElement(List list) : base(list)
    {
        _list = list;
        ClassName = list.StyleName;

        switch (list.ListStyleType)
        {
            case ListStyleType.Disc:
                LocalCss = "list-style-type: disc";
                TagToUse = "ul";
                break;
            case ListStyleType.Circle:
                LocalCss = "list-style-type: circle";
                TagToUse = "ul";
                break;
            case ListStyleType.Square:
                LocalCss = "list-style-type: square";
                TagToUse = "ul";
                break;
            case ListStyleType.Customized:
                LocalCss = $"list-style-type: '{_list.ListStyleTypeChar}'";
                TagToUse = "ul";
                break;
            case ListStyleType.Decimal:
                LocalCss = "list-style-type: decimal";
                TagToUse = "ol";
                break;
            case ListStyleType.DecimalLeadingZero:
                LocalCss = "list-style-type: decimal-leading-zero";
                TagToUse = "ol";
                break;
            case ListStyleType.UpperRoman:
                LocalCss = "list-style-type: upper-roman";
                TagToUse = "ol";
                break;
            case ListStyleType.LowerRoman:
                LocalCss = "list-style-type: lower-roman";
                TagToUse = "ol";
                break;
            case ListStyleType.UpperLatin:
                LocalCss = "list-style-type: upper-latin";
                TagToUse = "ol";
                break;
            case ListStyleType.LowerLatin:
                LocalCss = "list-style-type: lower-latin";
                TagToUse = "ol";
                break;
            default:
                throw new ArgumentOutOfRangeException();
        }

    }
}