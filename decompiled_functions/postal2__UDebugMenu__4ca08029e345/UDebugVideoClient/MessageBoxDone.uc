Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugVideoClient.MessageBoxDone'
function MessageBoxDone()
{
	local @NULL W;

	// End:0x63
	if(__NFUN_114__(W, ConfirmSettings))
	{
		ConfirmSettings = none;
		// End:0x63
		if(__NFUN_155__(int(Result), int(1)))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_112__("SetRes ", OldSettings));
			LoadAvailableSettings();
			MessageBox(ConfirmSettingsCancelTitle, ConfirmSettingsCancelText, 2, 3, 3);
		}
	}
	return;
}
