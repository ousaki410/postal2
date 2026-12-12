Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugVideoClient.SettingsChanged'
function SettingsChanged()
{
	local string NewSettings;

	// End:0x97
	if(bInitialized)
	{
		OldSettings = GetPlayerOwner().ConsoleCommand("GetCurrentRes");
		NewSettings = ResolutionCombo.GetValue();
		// End:0x97
		if(__NFUN_123__(NewSettings, OldSettings))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_112__("SetRes ", NewSettings));
			LoadAvailableSettings();
			ConfirmSettings = MessageBox(ConfirmSettingsTitle, ConfirmSettingsText, 0, 2, 0, 10);
		}
	}
	return;
}
