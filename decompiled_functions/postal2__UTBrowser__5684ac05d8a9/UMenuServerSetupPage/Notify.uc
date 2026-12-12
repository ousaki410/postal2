Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuServerSetupPage.Notify'
function Notify()
{
	local @NULL C;

	// End:0x218
	if(bInitialized)
	{
		switch(E)
		{
			// End:0x215
			case 1:
				switch(C)
				{
					// End:0x6F
					case DedicatedCheck:
						bDedicated = DedicatedCheck.bChecked;
						SaveConfigs();
						// End:0x6C
						if(bDedicated)
						{
							BotmatchParent.MessageBoxWindow = MessageBox(DedicatedWarningTitle, DedicatedWarningText, 2, 3);
						}
						// End:0x215
						break;
					// End:0x80
					case MaxPlayersEdit:
						MaxPlayersChanged();
						// End:0x215
						break;
					// End:0x91
					case MaxSpectatorsEdit:
						MaxSpectatorsChanged();
						// End:0x215
						break;
					// End:0xBA
					case AdminEMailEdit:
						Class'Engine.GameReplicationInfo'.default.AdminEmail = AdminEMailEdit.GetValue();
						// End:0x215
						break;
					// End:0xE3
					case AdminNameEdit:
						Class'Engine.GameReplicationInfo'.default.AdminName = AdminNameEdit.GetValue();
						// End:0x215
						break;
					// End:0x10C
					case ServerNameEdit:
						Class'Engine.GameReplicationInfo'.default.ServerName = ServerNameEdit.GetValue();
						// End:0x215
						break;
					// End:0x1B0
					case DoUplinkCheck:
						// End:0x163
						if(DoUplinkCheck.bChecked)
						{
							GetPlayerOwner().ConsoleCommand("set IpDrv.UdpServerUplink DoUplink True");							
						}
						else
						{
							GetPlayerOwner().ConsoleCommand("set IpDrv.UdpServerUplink DoUplink False");
						}
						IpServerClass.static.StaticSaveConfig();
						// End:0x215
						break;
					// End:0x212
					case ngWorldStatsCheck:
						// End:0x20C
						if(__NFUN_119__(GetLevel().Game, none))
						{
							GetLevel().Game.bEnableStatLogging = ngWorldStatsCheck.bChecked;
							GetLevel().Game.__NFUN_536__();
						}
						// End:0x215
						break;
						// End:0x215
						break;
					// End:0xFFFF
					default:
						break;
				}
			// End:0xFFFF
			default:
				break;
			}
	}
	else
	{
		super(UBrowserPageWindow).Notify(C, E);
		return;
	}
}
