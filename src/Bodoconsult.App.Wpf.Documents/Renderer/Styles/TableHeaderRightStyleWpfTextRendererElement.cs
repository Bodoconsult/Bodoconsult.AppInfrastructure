using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderRightStyle"/> instances
/// </summary>
public class TableHeaderRightStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderRightStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderRightStyleWpfTextRendererElement(TableHeaderRightStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderRightStyle";
    }
}