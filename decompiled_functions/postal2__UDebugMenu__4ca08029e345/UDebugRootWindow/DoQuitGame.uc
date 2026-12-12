Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugRootWindow.DoQuitGame'
function DoQuitGame()
{
	MenuBar.__NFUN_536__();
	// End:0x71
	if(__NFUN_119__(Root.GetLevel().Game, none))
	{
		Root.GetLevel().Game.__NFUN_536__();
		Root.GetLevel().Game.GameReplicationInfo.__NFUN_536__();
	}
	super.DoQuitGame();
	return;
}
