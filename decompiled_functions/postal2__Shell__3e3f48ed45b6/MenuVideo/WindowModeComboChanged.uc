Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.WindowModeComboChanged'
function WindowModeComboChanged()
{
	local bool bIsFullScreen;

	// End:0x2EC
	if(bUpdate)
	{
		bShouldSetRes = true;
		bIsFullScreen = bool(GetPlayerOwner().ConsoleCommand("GetFullScreen"));
		// End:0x120
		if(__NFUN_122__(WindowModeCombo.GetValue(), WindowModeSettings[int(0)]))
		{
			GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager FullscreenWindowed false");
			GetPlayerOwner().ConsoleCommand("SetFullscreenWindowed");
			GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager StartupFullscreen false");
		}
		// End:0x206
		if(__NFUN_122__(WindowModeCombo.GetValue(), WindowModeSettings[int(1)]))
		{
			GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager FullscreenWindowed false");
			GetPlayerOwner().ConsoleCommand("SetFullscreenWindowed");
			GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager StartupFullscreen true");
		}
		// End:0x2EC
		if(__NFUN_122__(WindowModeCombo.GetValue(), WindowModeSettings[int(2)]))
		{
			GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager FullscreenWindowed true");
			GetPlayerOwner().ConsoleCommand("SetFullscreenWindowed");
			GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager StartupFullscreen false");
		}
	}
	return;
}
