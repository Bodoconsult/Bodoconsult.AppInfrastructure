// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;
using System.Collections.Generic;

namespace Bodoconsult.Text.Documents;

/// <summary>
/// List for LDML text elements
/// </summary>
/// <typeparam name="T"></typeparam>
/// <remarks>
/// Default ctor
/// </remarks>
/// <param name="parent">Parent text element</param>
public sealed class ReadOnlyLdmlList<T>(object parent) : List<T> where T : DocumentElement
{
    /// <summary>
    /// Add an item to the list
    /// </summary>
    /// <param name="item"></param>
    public new void Add(T item)
    {
        throw new NotSupportedException("Not allowed to add items to this readonly list");
    }

    /// <summary>
    /// Add an item to the list
    /// </summary>
    /// <param name="item"></param>
    public void AddInternal(T item)
    {
        base.Add(item);
    }
}