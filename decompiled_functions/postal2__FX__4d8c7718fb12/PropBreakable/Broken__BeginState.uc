Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PropBreakable.Broken.BeginState'
function BeginState()
{
	// End:0x21
	if(__NFUN_119__(BrokenStaticMesh, none))
	{
		SetDrawType(8);
		SetStaticMesh(BrokenStaticMesh);		
	}
	else
	{
		// End:0x85
		if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
		{
			P2GameInfoSingle(Level.Game).TheGameState.AddPersistentWindow(self);
		}
		__NFUN_279__();
	}
	return;
}
