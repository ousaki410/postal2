Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTServerSetupPage.Notify'
function Notify()
{
	local @NULL C;

	// End:0x1A1
	if(bInitialized)
	{
		switch(E)
		{
			// End:0x19E
			case 1:
				switch(C)
				{
					// End:0x77
					case GamePasswordEdit:
						GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__(__NFUN_168__("set", "Engine.AccessControl"), "GamePassword "), GamePasswordEdit.GetValue()));
						// End:0x19B
						break;
					// End:0xAF
					case AdminPasswordEdit:
						Class'UTBrowser.UMenuBotmatchClientWindow'.default.AdminPassword = AdminPasswordEdit.GetValue();
						Class'UTBrowser.UMenuBotmatchClientWindow'.static.StaticSaveConfig();
						// End:0x19B
						break;
					// End:0xEE
					case EnableWebserverCheck:
						Class'UWeb.WebServer'.default.bEnabled = EnableWebserverCheck.bChecked;
						Class'UWeb.WebServer'.static.StaticSaveConfig();
						ShowOrHideWebAdminOptions();
						// End:0x19B
						break;
					// End:0x126
					case WebAdminUsernameEdit:
						Class'UTServerAdmin.UTServerAdmin'.default.AdminUsername = WebAdminUsernameEdit.GetValue();
						Class'UTServerAdmin.UTServerAdmin'.static.StaticSaveConfig();
						// End:0x19B
						break;
					// End:0x15E
					case WebAdminPasswordEdit:
						Class'UTServerAdmin.UTServerAdmin'.default.AdminPassword = WebAdminPasswordEdit.GetValue();
						Class'UTServerAdmin.UTServerAdmin'.static.StaticSaveConfig();
						// End:0x19B
						break;
					// End:0x198
					case ListenPortEdit:
						Class'UWeb.WebServer'.default.ListenPort = int(ListenPortEdit.GetValue());
						Class'UWeb.WebServer'.static.StaticSaveConfig();
						// End:0x19B
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x1A1
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		super.Notify(C, E);
		return;
	}
}
