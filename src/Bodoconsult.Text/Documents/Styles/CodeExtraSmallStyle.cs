// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Style for <see cref="CodeExtraSmall"/> instances
/// </summary>
public sealed class CodeExtraSmallStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public CodeExtraSmallStyle()
    {
        TagToUse = "CodeExtraSmallStyle";
        Name = TagToUse;
        FontName = Styleset.DefaultFontNameMonoSpaced;
        FontSize = Styleset.DefaultFontSize - 4;
    }
}