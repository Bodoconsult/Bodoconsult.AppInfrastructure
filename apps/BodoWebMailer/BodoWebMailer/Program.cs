// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Diagnostics;
using System.Runtime.Versioning;

namespace BodoWebMailer;

[SupportedOSPlatform("windows10.0.17763")]
internal class Program
{
    private static int Main(string[] args)
    {
        var starter = new BodoWebMailerConsoleStarter(args);
        return starter.Start();
        
        //var x = starter.Start();
        //Debug.Print($"Return value {x}");
        //return x;
    }
}