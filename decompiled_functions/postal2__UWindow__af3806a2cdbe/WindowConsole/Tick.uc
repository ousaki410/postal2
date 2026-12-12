Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.Tick'
event Tick()
{
	local float Delta;

	super(Interaction).Tick(Delta);
	// End:0xB0
	if(__NFUN_130__(__NFUN_130__(bLevelChange, __NFUN_119__(Root, none)), __NFUN_123__(string(Viewport.Actor.Level), OldLevel)))
	{
		OldLevel = string(Viewport.Actor.Level);
		// End:0xA1
		if(__NFUN_119__(Viewport.Actor.Level, Viewport.Actor.GetEntryLevel()))
		{
			bLevelChange = false;
		}
		Root.NotifyAfterLevelChange();
	}
	return;
}
