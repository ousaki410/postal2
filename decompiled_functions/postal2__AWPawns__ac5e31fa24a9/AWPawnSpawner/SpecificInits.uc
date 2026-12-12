Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWPawnSpawner.SpecificInits'
function SpecificInits()
{
	local @NULL Spawned;

	super(PawnSpawner).SpecificInits(Spawned);
	// End:0x37
	if(__NFUN_130__(__NFUN_180__(SpawnRate, float(0)), bHookedToTrigger))
	{
		Spawned.Event = 'None';
	}
	// End:0x81
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Spawned), none), __NFUN_119__(SpawnHeadSkin, none)))
	{
		P2MoCapPawn(Spawned).HeadSkin = SpawnHeadSkin;
		P2MoCapPawn(Spawned).SetupHead();
	}
	return;
}
