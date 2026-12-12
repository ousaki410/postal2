Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuServerSetupPage.Created'
function Created()
{
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	bInitialized = false;
	super(UBrowserPageWindow).Created();
	DedicatedCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	DedicatedCheck.SetText(DedicatedText);
	DedicatedCheck.SetHelpText(DedicatedHelp);
	DedicatedCheck.SetFont(ControlFont);
	DedicatedCheck.SetValue(bDedicated);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.7500000));
	DoUplinkCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	DoUplinkCheck.SetText(DoUplinkText);
	DoUplinkCheck.SetHelpText(DoUplinkHelp);
	DoUplinkCheck.SetFont(ControlFont);
	IpServerClass = Class<Object>(DynamicLoadObject("IpDrv.UdpServerUplink", Class'Core.Class'));
	DoUplinkCheck.bChecked = __NFUN_124__(GetPlayerOwner().ConsoleCommand("get IpDrv.UdpServerUplink DoUplink"), "True");
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.7500000));
	ngWorldStatsCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	ngWorldStatsCheck.SetText(ngWorldStatsText);
	ngWorldStatsCheck.SetHelpText(ngWorldStatsHelp);
	ngWorldStatsCheck.SetFont(ControlFont);
	// End:0x24B
	if(__NFUN_119__(GetLevel().Game, none))
	{
		ngWorldStatsCheck.bChecked = GetLevel().Game.default.bEnableStatLogging;		
	}
	else
	{
		ngWorldStatsCheck.bDisabled = true;
	}
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.7500000));
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.5000000));
	// End:0x3D4
	if(BotmatchParent.bNetworkGame)
	{
		MaxPlayersEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
		MaxPlayersEdit.SetText(MaxPlayersText);
		MaxPlayersEdit.SetHelpText(MaxPlayersHelp);
		MaxPlayersEdit.SetFont(9);
		MaxPlayersEdit.SetNumericOnly(true);
		MaxPlayersEdit.SetMaxLength(2);
		MaxPlayersEdit.SetDelayedNotify(true);
		__NFUN_184__(ControlOffset, ControlHeight);
		MaxSpectatorsEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
		MaxSpectatorsEdit.SetText(MaxSpectatorsText);
		MaxSpectatorsEdit.SetHelpText(MaxSpectatorsHelp);
		MaxSpectatorsEdit.SetFont(9);
		MaxSpectatorsEdit.SetNumericOnly(true);
		MaxSpectatorsEdit.SetMaxLength(2);
		MaxSpectatorsEdit.SetDelayedNotify(true);
		__NFUN_184__(ControlOffset, ControlHeight);
	}
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.5000000));
	ServerNameEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	ServerNameEdit.SetText(ServerNameText);
	ServerNameEdit.SetHelpText(ServerNameHelp);
	ServerNameEdit.SetFont(ControlFont);
	ServerNameEdit.SetNumericOnly(false);
	ServerNameEdit.SetMaxLength(205);
	ServerNameEdit.SetDelayedNotify(true);
	ServerNameEdit.SetValue(Class'Engine.GameReplicationInfo'.default.ServerName);
	__NFUN_184__(ControlOffset, ControlHeight);
	AdminNameEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	AdminNameEdit.SetText(AdminNameText);
	AdminNameEdit.SetHelpText(AdminNameHelp);
	AdminNameEdit.SetFont(ControlFont);
	AdminNameEdit.SetNumericOnly(false);
	AdminNameEdit.SetMaxLength(205);
	AdminNameEdit.SetDelayedNotify(true);
	AdminNameEdit.SetValue(Class'Engine.GameReplicationInfo'.default.AdminName);
	__NFUN_184__(ControlOffset, ControlHeight);
	AdminEMailEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	AdminEMailEdit.SetText(AdminEmailText);
	AdminEMailEdit.SetHelpText(AdminEMailHelp);
	AdminEMailEdit.SetFont(ControlFont);
	AdminEMailEdit.SetNumericOnly(false);
	AdminEMailEdit.SetMaxLength(205);
	AdminEMailEdit.SetDelayedNotify(true);
	AdminEMailEdit.SetValue(Class'Engine.GameReplicationInfo'.default.AdminEmail);
	__NFUN_184__(ControlOffset, ControlHeight);
	return;
}
