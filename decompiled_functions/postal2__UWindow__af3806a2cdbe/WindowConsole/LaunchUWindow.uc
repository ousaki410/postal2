Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.LaunchUWindow'
function LaunchUWindow()
{
	Viewport.bSuspendPrecaching = true;
	bUWindowActive = __NFUN_129__(bQuickKeyEnable);
	Viewport.bShowWindowsMouse = true;
	// End:0x45
	if(bQuickKeyEnable)
	{
		bNoDrawWorld = false;		
	}
	else
	{
		// End:0x89
		if(__NFUN_154__(int(Viewport.Actor.Level.NetMode), int(NM_Standalone)))
		{
			Viewport.Actor.SetPause(true);
		}
		bNoDrawWorld = ShowDesktop;
	}
	// End:0xB2
	if(__NFUN_119__(Root, none))
	{
		Root.bWindowVisible = true;
	}
	__NFUN_113__('UWindow');
	return;
}
