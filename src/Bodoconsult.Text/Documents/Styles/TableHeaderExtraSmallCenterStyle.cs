// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Style for <see cref="Table"/> instances
/// </summary>
public sealed class TableHeaderExtraSmallCenterStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallCenterStyle()
    {
        TagToUse = "TableHeaderExtraSmallCenterStyle";
        Name = TagToUse;
        Bold = true;
        //BorderBrush = new SolidColorBrush(Styleset.DefaultColor);
        //BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
        Paddings = new Thickness(Styleset.DefaultTablePaddingWidth);
        TextAlignment = TypoTextAlignment.Center;
        LineSpacingRule = App.Abstractions.Interfaces.LineSpacingRule.Auto;
        FontSize = Styleset.DefaultFontSize - 4;
    }
}