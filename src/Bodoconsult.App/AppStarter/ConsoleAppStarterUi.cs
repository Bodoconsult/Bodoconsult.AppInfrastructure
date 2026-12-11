// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.
// Licence MIT

using System.Diagnostics;
using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.App.Helpers;

namespace Bodoconsult.App.AppStarter;

/// <summary>
/// Implementation of <see cref="IAppStarterUi"/> for console app
/// </summary>
public class ConsoleAppStarterUi : BaseAppStarterUi
{
    private CancellationTokenSource? _cancellationTokenSource;

    /// <summary>
    /// Default ctor
    /// </summary>
    public ConsoleAppStarterUi(IAppBuilder appStarterProcessHandler) : base(appStarterProcessHandler)
    {
        ConsoleService = new ConsoleService();

        //// App is a WinForms app, therefore the console is normally hidden.
        //// We access the hidden console here and make it visible 
        //ConsoleService.CsAllocConsole();

        //ConsoleService.ConsoleHandle = ConsoleService.CsGetConsoleWindow();
        //ConsoleService.CsShowWindow(ConsoleService.ConsoleHandle, ConsoleService.ShowWindowShow);
    }

    /// <summary>
    /// Message shown during console is waiting
    /// </summary>
    public string MsgConsoleWait { get; set; } = string.Empty;

    /// <summary>
    /// Message "how to shitdon server app"
    /// </summary>
    public string MsgHowToShutdownServer { get; set; } = string.Empty;

    /// <summary>
    /// Wait while the application runs
    /// </summary>
    public override void Wait()
    {
        try
        {
            var msg = MsgConsoleWait;

            AppBuilder.AppGlobals.Logger?.LogInformation(msg);
            Debug.Print(msg);
            Debug.Print(MsgHowToShutdownServer);

            _cancellationTokenSource = new CancellationTokenSource();

            while (!_cancellationTokenSource.Token.IsCancellationRequested)
            {
                AsyncHelper.Delay(1000, _cancellationTokenSource.Token);
            }
        }
        catch (OperationCanceledException)
        {
            // Do nothing
        }
        catch (Exception e)
        {
            HandleException(e);
        }
    }

    /// <summary>
    /// Show a message and then terminate the app
    /// </summary>
    /// <param name="message">Message to show before app termination</param>
    /// <param name="appTitle">App title to set</param>
    public override void TerminateAppWithMessage(string message, string appTitle)
    {
        try
        {
            _cancellationTokenSource?.Cancel(false);
        }
        catch (OperationCanceledException)
        {
            // Do nothing
        }
        catch (Exception e)
        {
            HandleException(e);
        }

        Debug.Print(message);
        Console.WriteLine(message);
        AsyncHelper.Delay(3000);
    }

    /// <summary>
    /// Central handling for exceptions
    /// </summary>
    /// <param name="e"></param>
    public override void HandleException(Exception? e)
    {
        if (e is null)
        {
            return;
        }

        try
        {
            var msg = UiMessages.HandleException(e);

            // ToDo: correct handling of line breaks
            Debug.Print(msg);
        }
        catch (Exception exception)
        {
            Debug.Print(exception.Message);
        }

        AsyncHelper.Delay(5000);
        Environment.Exit(0);
    }
}