Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.CloseUWindow'
function CloseUWindow()
{
	// End:0x24
	if(__NFUN_129__(bQuickKeyEnable))
	{
		Viewport.Actor.SetPause(false);
	}
	bNoDrawWorld = false;
	bQuickKeyEnable = false;
	bUWindowActive = false;
	Viewport.bShowWindowsMouse = false;
	// End:0x69
	if(__NFUN_119__(Root, none))
	{
		Root.bWindowVisible = false;
	}
	__NFUN_113__('None');
	Viewport.bSuspendPrecaching = false;
	return;
}
