Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.Tick'
function Tick()
{
	local float Delta;

	// End:0x2A
	if(bRequestQuit)
	{
		// End:0x1E
		if(__NFUN_177__(QuitTime, 0.2500000))
		{
			DoQuitGame();
		}
		__NFUN_184__(QuitTime, Delta);
	}
	super.Tick(Delta);
	return;
}
