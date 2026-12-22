// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.App.Abstractions.Delegates;

/// <summary>
/// Request application stop delegate
/// </summary>
public delegate void RequestApplicationStopDelegate();

/// <summary>
/// A delegate for "status message" method calls getting a string an input parameter
/// </summary>
/// <param name="message">Input string</param>
public delegate void StatusMessageDelegate(string message);

/// <summary>
/// Delegate fired if the app finds no valid license
/// </summary>
/// <param name="message">Message to show if license is missing</param>
public delegate void LicenseMissingDelegate(string message);

/// <summary>
/// Delegate called if a fatale app exception has been raised and a message to the UI has to be sent before app terminates
/// </summary>
/// <param name="e"></param>
/// <returns>A string to shown to the user on UI before app terminates</returns>
public delegate string HandleFatalExceptionDelegate(Exception e);

/// <summary>
/// Delegate called if an app exception has been raised and a message to the UI has to be sent before app terminates
/// </summary>
/// <param name="e">Raised exception to handle</param>
public delegate void HandleExceptionDelegate(Exception e);

/// <summary>
/// A delegate for converting a notification to the target object to transfer to the client
/// </summary>
/// <param name="notification">Current notification</param>
/// <returns>Target object to transfer to the client</returns>
public delegate object NotificationToTargetTransferObjectDelegate(IClientNotification notification);

/// <summary>
/// Delegate to read a string input from console, UI, etc.
/// </summary>
/// <param name="message">Message to show to user inputting the string</param>
/// <returns>Read string input</returns>
public delegate string ReadStringDelegate(string message);

/// <summary>
/// Translate a string given by a key value
/// </summary>
/// <param name="key">The key of the string to translate</param>
/// <returns>Translated string</returns>
public delegate string? TranslateDelegate(string key);

/// <summary>
/// Translate a string given by a key value
/// </summary>
/// <param name="key">The key of the string to translate</param>
/// <param name="args">Optional args</param>
/// <returns>Translated string</returns>
public delegate string? TranslateWithParamsDelegate(string key, params object[] args);

/// <summary>
/// Get an image as byte array from a resource
/// </summary>
/// <param name="resourcePath">A path to resource. The delegate method has to know how to handle the path</param>
/// <returns>Image as byte array</returns>
public delegate byte[] ImageFromResourceDelegate(string resourcePath);