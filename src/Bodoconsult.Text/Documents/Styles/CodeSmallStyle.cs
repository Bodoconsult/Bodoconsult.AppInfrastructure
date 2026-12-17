// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Style for <see cref="CodeSmall"/> instances
/// </summary>
public sealed class CodeSmallStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeSmallStyle()
    {
        TagToUse = "CodeSmallStyle";
        Name = TagToUse;
        FontName = Styleset.DefaultFontNameMonoSpaced;
        FontSize = Styleset.DefaultFontSize - 2;
    }
}