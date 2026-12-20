// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;
using System.Collections.Generic;
using Bodoconsult.Text.Helpers;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// Subheader
/// </summary>
public sealed class SubHeader : ParagraphBase
{
    /// <summary>
    /// Static list with all allowed inline elements for paragraphs
    /// </summary>
    private static readonly List<Type> AllAllowedInlines =
    [
        typeof(Span),
        //typeof(Bold),
        //typeof(Italic),
        typeof(LineBreak)
    ];
    
    /// <summary>
    /// Default ctor
    /// </summary>
    public SubHeader()
    {
        // No blocks allowed

        // Add allowed inlines
        AllowedInlines.AddRange(AllAllowedInlines);

        TagToUse = string.Intern("SubHeader");
    }

    /// <summary>
    /// Ctor with string content
    /// </summary>
    public SubHeader(string content)
    {
        // No blocks allowed

        // Add allowed inlines
        AllowedInlines.AddRange(AllAllowedInlines);

        TagToUse = string.Intern("SubHeader");

        ElementContentParser.Parse(content, this);
    }
}