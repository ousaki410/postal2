Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.UWindows.BeginState'
function BeginState()
{
	bVisible = true;
	bRequiresTick = true;
	bWindowVisible = true;
	bUWindowActive = true;
	ViewportOwner.bShowWindowsMouse = true;
	ViewportOwner.bSuspendPrecaching = true;
	// End:0x93
	if(__NFUN_130__(__NFUN_154__(int(ViewportOwner.Actor.Level.NetMode), int(NM_Standalone)), __NFUN_129__(bDontPauseOrUnPause)))
	{
		ViewportOwner.Actor.SetPause(true);
	}
	// End:0xB8
	if(__NFUN_130__(bAllowConsole, __NFUN_119__(ConsoleWindow, none)))
	{
		ConsoleWindow.ShowWindow();
	}
	return;
}
