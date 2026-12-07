// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using BodoFileTransfer.Business.Interfaces;
using BodoFileTransfer.Business.Model;
using System;
using System.Collections.Generic;
using System.Linq;

namespace BodoFileTransfer.Business.AccountHandling;

/// <summary>
/// Manages accounts for user interface
/// </summary>
public class AccountManagementHandler : IAccountManagementHandler
{
    private readonly IBodoFileTransferAppGlobals _appGlobals;
    private readonly IDataHandler _dataHandler;

    /// <summary>
    /// Default ctor
    /// </summary>
    /// <param name="dataHandler">Data handler to use</param>
    /// <param name="appGlobals">Current app globals</param>
    public AccountManagementHandler(IDataHandler dataHandler, IAppGlobals appGlobals)
    {
        _dataHandler = dataHandler;

        if (appGlobals is not IBodoFileTransferAppGlobals globals)
        {
            throw new ArgumentException("AppGlobals is not IBodoFileTransferAppGlobals");
        }
        _appGlobals = globals;
    }


    /// <summary>
    /// Load all accounts
    /// </summary>
    public void LoadAccounts()
    {
        // ToDo: only accounts for a user
        var accounts = _dataHandler.GetAllAccounts();

        if (accounts.Count == 0)
        {
            return;
        }

        foreach (var account in accounts)
        {
            Accounts.Add(account);
            var ah = new AccountHandler(account, _dataHandler, _appGlobals);
            AccountHandlers.Add(ah);
        }

        SelectAccount(accounts[0]);
    }

    /// <summary>
    /// Current account
    /// </summary>
    public Account CurrentAccount { get; private set; }

    /// <summary>
    /// Current account handler
    /// </summary>
    public IAccountHandler CurrentAccountHandler { get; private set; }

    /// <summary>
    /// All loaded accounts
    /// </summary>
    public List<Account> Accounts { get; } = [];

    /// <summary>
    /// All loaded account handler
    /// </summary>
    public List<IAccountHandler> AccountHandlers { get; } = [];

    /// <summary>
    /// Select an account
    /// </summary>
    /// <param name="account">Account to select</param>
    public void SelectAccount(Account account)
    {
        CurrentAccount = account;
        CurrentAccountHandler = AccountHandlers.First(x => x.Account.Id == account.Id);
    }
}