Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPlayer.EnableDebugMenu'
exec function EnableDebugMenu()
{
	bEnableDebugMenu = __NFUN_129__(bEnableDebugMenu);
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "FPSGame.FPSPlayer bEnableDebugMenu"), string(bEnableDebugMenu)));
	// End:0xC9
	if(bEnableDebugMenu)
	{
		ClientMessage("Warning: Debug menu disables achievements and flags all saves as cheated until disabled. For modding only!");		
	}
	else
	{
		ClientMessage("Debug menu disabled. Disable cheats and reload game to re-enable achievements.");
	}
	return;
}
