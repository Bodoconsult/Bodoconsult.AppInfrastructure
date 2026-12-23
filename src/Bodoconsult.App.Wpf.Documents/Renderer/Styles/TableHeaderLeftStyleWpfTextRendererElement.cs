using Bodoconsult.Text.Documents;

namespace Bodoconsult.App.Wpf.Documents.Renderer.Styles;

/// <summary>
/// WPF rendering element for <see cref="TableHeaderLeftStyle"/> instances
/// </summary>
public class TableHeaderLeftStyleWpfTextRendererElement : WpfParagraphStyleTextRendererElementBase
{
    private readonly TableHeaderLeftStyle _style;

    /// <summary>
    /// Default ctor
    /// </summary>
    public TableHeaderLeftStyleWpfTextRendererElement(TableHeaderLeftStyle style) : base(style)
    {
        _style = style;
        ClassName = "TableHeaderLeftStyle";
    }
}