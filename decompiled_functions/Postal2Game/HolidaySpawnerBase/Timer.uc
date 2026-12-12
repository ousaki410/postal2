Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.HolidaySpawnerBase.Timer'
event Timer()
{
	local int GroupToSpawn;

	// End:0x6F
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).GetPlayer(), none)), __NFUN_119__(P2GameInfoSingle(Level.Game).GetPlayer().GetCurrentSceneManager(), none)))
	{
		return;
	}
	i = 0;
	J0x76:

	// End:0x76C [Loop If]
	if(__NFUN_150__(i, Spawns.Length))
	{
		RandSeed = __NFUN_195__();
		// End:0x762
		if(__NFUN_130__(__NFUN_130__(__NFUN_178__(RandSeed, Spawns[i].SpawnChancePct), PSG.IsHoliday(Spawns[i].HolidayName)), __NFUN_132__(__NFUN_154__(Spawns[i].MaxSpawnedPerLevel, 0), __NFUN_150__(Spawns[i].NumSpawnedThisLevel, Spawns[i].MaxSpawnedPerLevel))))
		{
			GroupToSpawn = i;
			// End:0x152
			foreach __NFUN_313__(Class'Postal2Game.P2Player', Player)
			{
				// End:0x151
				if(__NFUN_119__(Player.MyPawn, none))
				{
					PlayerPawn = Player.MyPawn;
					// End:0x152
					break;
				}				
			}			
			// End:0x762
			if(__NFUN_119__(PlayerPawn, none))
			{
				bSuccess = false;
				SpawnAttempts = 0;
				J0x16D:

				// End:0x762 [Loop If]
				if(__NFUN_129__(bSuccess))
				{
					__NFUN_165__(SpawnAttempts);
					// End:0x1B1
					if(__NFUN_154__(int(Spawns[GroupToSpawn].SpawnLocation), int(0)))
					{
						SpawnOrigin = SpawnLocations[__NFUN_167__(SpawnLocations.Length)];						
					}
					else
					{
						SpawnOrigin = PlayerPawn.Location;
					}
					RandDir = Vector(__NFUN_320__());
					RandDir.Z = 0.0000000;
					SpawnLocMin = __NFUN_212__(RandDir, Spawns[GroupToSpawn].SpawnRadiusMin);
					SpawnLocMax = __NFUN_212__(RandDir, Spawns[GroupToSpawn].SpawnRadiusMax);
					MaxCollisionRadius = 0.0000000;
					i = 0;
					J0x22C:

					// End:0x298 [Loop If]
					if(__NFUN_150__(i, Spawns[GroupToSpawn].Pawns.Length))
					{
						__NFUN_184__(MaxCollisionRadius, __NFUN_245__(Spawns[GroupToSpawn].Pawns[i].default.CollisionRadius, Spawns[GroupToSpawn].Pawns[i].default.CollisionHeight));
						__NFUN_165__(i);
						// [Loop Continue]
						goto J0x22C;
					}
					__NFUN_182__(MaxCollisionRadius, 1.5000000);
					TraceStart = __NFUN_215__(SpawnOrigin, SpawnLocMax);
					TraceEnd = __NFUN_215__(SpawnOrigin, SpawnLocMin);
					HitLocation.X = RandRange(TraceStart.X, TraceEnd.X);
					HitLocation.Y = RandRange(TraceStart.Y, TraceEnd.Y);
					HitLocation.Z = RandRange(TraceStart.Z, TraceEnd.Z);
					SpawnPoint = none;
					// End:0x370
					foreach __NFUN_310__(Class'Engine.PathNode', SpawnPoint, 500.0000000, HitLocation)
					{
						HitLocation = SpawnPoint.Location;
						// End:0x370
						break;						
					}					
					bCheckSpawn = __NFUN_119__(SpawnPoint, none);
					// End:0x3C5
					if(__NFUN_130__(bCheckSpawn, __NFUN_154__(int(Spawns[GroupToSpawn].SpawnLocation), int(2))))
					{
						bCheckSpawn = __NFUN_129__(__NFUN_548__(PlayerPawn.Location, HitLocation));
					}
					// End:0x445
					if(__NFUN_130__(bCheckSpawn, __NFUN_154__(int(Spawns[GroupToSpawn].SpawnLocation), int(3))))
					{
						bCheckSpawn = __NFUN_130__(__NFUN_177__(__NFUN_219__(Vector(PlayerPawn.Controller.GetViewRotation()), __NFUN_226__(__NFUN_216__(HitLocation, PlayerPawn.Location))), float(0)), __NFUN_548__(PlayerPawn.Location, HitLocation));
					}
					// End:0x73E
					if(bCheckSpawn)
					{
						CollidedActor = none;
						// End:0x487
						foreach __NFUN_321__(Class'Engine.Actor', CollidedActor, MaxCollisionRadius, HitLocation)
						{
							// End:0x486
							if(__NFUN_129__(CollidedActor.bHidden))
							{
								// End:0x487
								break;
							}							
						}						
						// End:0x73E
						if(__NFUN_114__(CollidedActor, none))
						{
							BadGuySpawnAttempts = 0;
							i = 0;
							J0x4A1:

							// End:0x72A [Loop If]
							if(__NFUN_150__(i, Spawns[GroupToSpawn].Pawns.Length))
							{
								SpawnedPawn = none;
								J0x4C3:

								// End:0x711 [Loop If]
								if(__NFUN_114__(SpawnedPawn, none))
								{
									__NFUN_165__(BadGuySpawnAttempts);
									// End:0x4E4
									if(__NFUN_151__(BadGuySpawnAttempts, 100))
									{
										// [Explicit Break]
										goto J0x711;
									}
									SpawnLoc = HitLocation;
									__NFUN_184__(SpawnLoc.X, __NFUN_175__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), MaxCollisionRadius), MaxCollisionRadius));
									__NFUN_184__(SpawnLoc.Y, __NFUN_175__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), MaxCollisionRadius), MaxCollisionRadius));
									__NFUN_184__(SpawnLoc.Z, __NFUN_175__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), MaxCollisionRadius), MaxCollisionRadius));
									TraceEnd = SpawnLoc;
									__NFUN_185__(TraceEnd.Z, float(2048));
									CollidedActor = __NFUN_277__(HitLocation, HitNormal, TraceEnd, SpawnLoc, false);
									// End:0x5D4
									if(__NFUN_119__(CollidedActor, none))
									{
										SpawnLoc = HitLocation;
										__NFUN_223__(SpawnLoc, __NFUN_213__(Spawns[GroupToSpawn].Pawns[i].default.CollisionHeight, HitNormal));
									}
									SpawnedPawn = __NFUN_278__(Spawns[GroupToSpawn].Pawns[i],,, SpawnLoc);
									// End:0x70E
									if(__NFUN_119__(SpawnedPawn, none))
									{
										// End:0x63B
										if(__NFUN_123__(Spawns[GroupToSpawn].GangName, ""))
										{
											SpawnedPawn.Gang = Spawns[GroupToSpawn].GangName;
										}
										AddController(SpawnedPawn);
										// End:0x67E
										if(__NFUN_119__(SpawnedPawn.Controller, none))
										{
											SpawnedPawn.SetupNextState(Spawns[GroupToSpawn].PawnInitialState, PlayerPawn);
										}
										__NFUN_278__(Spawns[GroupToSpawn].SpawnEffect,,, HitLocation);
										// End:0x6FC
										if(__NFUN_119__(Spawns[GroupToSpawn].SpawnMarker, none))
										{
											Spawns[GroupToSpawn].SpawnMarker.static.NotifyControllersStatic(Level, Spawns[GroupToSpawn].SpawnMarker, SpawnedPawn, SpawnedPawn, Spawns[GroupToSpawn].SpawnMarkerRadius, SpawnLoc);
										}
										__NFUN_165__(Spawns[GroupToSpawn].NumSpawnedThisLevel);
									}
									// [Loop Continue]
									goto J0x4C3;
								}
								J0x711:

								// End:0x720
								if(__NFUN_151__(BadGuySpawnAttempts, 100))
								{
									// [Explicit Break]
									goto J0x72A;
								}
								__NFUN_165__(i);
								// [Loop Continue]
								goto J0x4A1;
							}
							J0x72A:

							// End:0x73E
							if(__NFUN_152__(BadGuySpawnAttempts, 100))
							{
								bSuccess = true;
							}
						}
					}
					// End:0x75F
					if(__NFUN_130__(__NFUN_129__(bSuccess), __NFUN_153__(SpawnAttempts, 100)))
					{
						bSuccess = true;
					}
					// [Loop Continue]
					goto J0x16D;
				}
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x76;
	}
	return;
}
