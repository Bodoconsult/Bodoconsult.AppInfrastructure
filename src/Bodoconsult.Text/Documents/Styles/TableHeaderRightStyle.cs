using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Style for <see cref="Table"/> instances
/// </summary>
public sealed class TableHeaderRightStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderRightStyle()
    {
        TagToUse = "TableHeaderRightStyle";
        Name = TagToUse;
        Bold = true;
        //BorderBrush = new SolidColorBrush(Styleset.DefaultColor);
        //BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
        Paddings = new Thickness(Styleset.DefaultTablePaddingWidth);
        TextAlignment = TypoTextAlignment.Right;
        LineSpacingRule = App.Abstractions.Interfaces.LineSpacingRule.Auto;
    }
}