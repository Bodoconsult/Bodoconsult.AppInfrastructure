// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Style for <see cref="Cell"/> instances
/// </summary>
public sealed class CellExtraSmallCenterStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public CellExtraSmallCenterStyle()
    {
        TagToUse = "CellExtraSmallCenterStyle";
        Name = TagToUse;
        TextAlignment = TypoTextAlignment.Center;
        //BorderBrush = new SolidColorBrush(Styleset.DefaultColor);
        //BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
        Paddings = new Thickness(0.5 * Styleset.DefaultTablePaddingWidth);
        LineSpacingRule = App.Abstractions.Interfaces.LineSpacingRule.Auto;
        FontSize = Styleset.DefaultFontSize - 4;
    }
}