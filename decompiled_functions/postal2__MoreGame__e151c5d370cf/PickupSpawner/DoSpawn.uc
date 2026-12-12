Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.PickupSpawner.DoSpawn'
function DoSpawn()
{
	local Class UseClass;

	// End:0x67
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, CollisionRadius, Location)
	{
		// End:0x66
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bBlockActors), HitActor.bBlockPlayers), __NFUN_129__(HitActor.bStatic)))
		{			
			return;
		}		
	}	
	SpawnLoc = Location;
	SpawnRot = Rotation;
	UseClass = GetSpawnClass();
	// End:0xB3
	if(__NFUN_119__(UseClass, none))
	{
		Spawned = __NFUN_278__(UseClass,, MyTag, SpawnLoc, SpawnRot);
	}
	// End:0xEC
	if(__NFUN_119__(Spawned, none))
	{
		// End:0xE1
		if(__NFUN_255__(MyEvent, 'None'))
		{
			Spawned.Event = MyEvent;
		}
		SpecificInits(Spawned);
	}
	return;
}
