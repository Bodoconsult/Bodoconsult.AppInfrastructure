// Copyright (c) Bodoconsult EDV-Dienstleistungen. All rights reserved.

namespace JobExecuter.Dal.Delegates;

/// <summary>
/// Send status changed message delegate
/// </summary>
/// <param name="message">message to show</param>
/// <param name="data">data parameters to show in message</param>
public delegate void SetStatusDelegate(string message, params object[] data);

///// <summary>
///// Delegate called if an app exception has been raised and a message to the UI has to be sent before app terminates
///// </summary>
///// <param name="e">Raised exception to handle</param>
//public delegate void HandleExceptionDelegate(Exception e);
