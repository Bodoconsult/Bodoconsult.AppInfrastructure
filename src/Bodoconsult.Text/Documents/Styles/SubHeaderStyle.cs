// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

namespace Bodoconsult.Text.Documents;

/// <summary>
/// A style for a left aligned subheader paragraph
/// </summary>
public sealed class SubHeaderStyle : ParagraphStyleBase
{
    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeaderStyle()
    {
        TagToUse = "SubHeaderStyle";
        Name = TagToUse;
        KeepWithNextParagraph = true;
        Bold = true;
        Margins.Top = 2 * Margins.Top;
    }
}