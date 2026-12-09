// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System.Collections.Generic;

namespace JobExecuter.Dal.Model;

/// <summary>
/// Info for scripting a database
/// </summary>
public sealed class DatabaseInfo
{
    /// <summary>
    /// Name of the database
    /// </summary>
    public string Name { get; set; }

    /// <summary>
    /// A list with table names to script the content for
    /// </summary>
    public List<string> TablesToScript { get; set; }
}