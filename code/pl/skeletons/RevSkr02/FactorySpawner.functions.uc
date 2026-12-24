// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr02.u

// obj decompile RevSkr02.FactorySpawner.DoSpawn

function DoSpawn()
{
	local Class UseClass;

	// End:0x18
	if(__NFUN_132__(__NFUN_129__(bActive), bDisabled))
	{
		return;
	}
	// End:0x2F
	if(__NFUN_177__(SpawnRate, float(0)))
	{
		__NFUN_280__(GetRate(), false);
	}
	// End:0x5B
	if(__NFUN_130__(bSpawnWhenNotSeen, __NFUN_179__(__NFUN_174__(LastRenderTime, 0.5000000), Level.TimeSeconds)))
	{
		return;
	}
	// End:0x6A
	if(bMonitorWorld)
	{
		MonitorWorld();
	}
	// End:0x8F
	if(__NFUN_130__(__NFUN_151__(NumToKeepAlive, 0), __NFUN_153__(TotalAlive, NumToKeepAlive)))
	{
		__NFUN_113__('Waiting');
		return;
	}
	// End:0xF6
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, CollisionRadius, Location)
	{
		// End:0xF5
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bBlockActors), HitActor.bBlockPlayers), __NFUN_129__(HitActor.bStatic)))
		{			
			return;
		}		
	}	
	SpawnLoc = Location;
	SpawnRot = Rotation;
	UseClass = GetSpawnClass();
	// End:0x147
	if(__NFUN_119__(UseClass, none))
	{
		Spawned = __NFUN_278__(UseClass,, SpawnTag, SpawnLoc, SpawnRot, SpawnSkin);
	}
	// End:0x1A5
	if(__NFUN_119__(Spawned, none))
	{
		Spawned.Event = Tag;
		SpecificInits(Spawned);
		__NFUN_165__(TotalSpawned);
		__NFUN_165__(TotalAlive);
		// End:0x1A5
		if(__NFUN_130__(__NFUN_155__(MaxSpawned, 0), __NFUN_153__(TotalSpawned, MaxSpawned)))
		{
			bDisabled = true;
			return;
		}
	}
	return;
}

// obj decompile RevSkr02.FactorySpawner.GetSpawnClass

function GetSpawnClass()
{
	local Class ReturnValue;

	return SpawnClases[__NFUN_167__(MaxClasses)];
	return;
}
