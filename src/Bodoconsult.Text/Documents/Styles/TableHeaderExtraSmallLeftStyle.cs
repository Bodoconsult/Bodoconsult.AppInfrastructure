// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Style for <see cref="Table"/> instances
/// </summary>
public sealed class TableHeaderExtraSmallLeftStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderExtraSmallLeftStyle()
    {
        TagToUse = "TableHeaderExtraSmallLeftStyle";
        Name = TagToUse;
        Bold = true;
        //BorderBrush = new SolidColorBrush(Styleset.DefaultColor);
        //BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
        Paddings = new Thickness(Styleset.DefaultTablePaddingWidth);
        TextAlignment = TypoTextAlignment.Left;
        LineSpacingRule = App.Abstractions.Interfaces.LineSpacingRule.Auto;
        FontSize = Styleset.DefaultFontSize - 4;
    }
}