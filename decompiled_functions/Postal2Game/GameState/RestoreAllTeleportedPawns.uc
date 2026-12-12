Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.RestoreAllTeleportedPawns'
function RestoreAllTeleportedPawns()
{
	local @NULL PlayerPawn;

	Lev = PlayerPawn.Level;
	i = 0;
	J0x1B:

	// End:0x265 [Loop If]
	if(__NFUN_150__(i, TeleportedPawns.Length))
	{
		Loc = PlayerPawn.FindBestLocAfterTeleport(PlayerPawn.Location, __NFUN_215__(PlayerPawn.Location, TeleportedPawns[i].offset), PlayerPawn.CollisionHeight);
		aClass = Class<Actor>(DynamicLoadObject(TeleportedPawns[i].ClassName, Class'Core.Class'));
		j = 0;
		NearbyPawn = none;
		J0xB0:

		// End:0x25B [Loop If]
		if(__NFUN_130__(__NFUN_150__(j, 5), __NFUN_114__(NearbyPawn, none)))
		{
			NearbyPawn = FPSPawn(Lev.__NFUN_278__(aClass, Lev, TeleportedPawns[i].Tag, Loc));
			// End:0x1DA
			if(__NFUN_119__(NearbyPawn, none))
			{
				// End:0x154
				if(__NFUN_130__(__NFUN_119__(NearbyPawn.ControllerClass, none), __NFUN_114__(NearbyPawn.Controller, none)))
				{
					NearbyPawn.Controller = __NFUN_278__(NearbyPawn.ControllerClass);
				}
				// End:0x1C8
				if(__NFUN_119__(NearbyPawn.Controller, none))
				{
					NearbyPawn.Controller.Possess(NearbyPawn);
					cont = LambController(NearbyPawn.Controller);
					// End:0x1C8
					if(__NFUN_119__(cont, none))
					{
						cont.PostTeleportWithPlayer(TeleportedPawns[i], PlayerPawn);
					}
				}
				NearbyPawn.CheckForAIScript();
				// [Explicit Continue]
				goto J0x251;
			}
			fCheck = __NFUN_171__(__NFUN_174__(__NFUN_171__(5.0000000, __NFUN_195__()), float(1)), PlayerPawn.CollisionRadius);
			vcheck = __NFUN_213__(fCheck, __NFUN_252__());
			// End:0x236
			if(__NFUN_176__(vcheck.Z, float(0)))
			{
				vcheck.Z = __NFUN_169__(vcheck.Z);
			}
			Loc = __NFUN_215__(PlayerPawn.Location, vcheck);
			J0x251:

			__NFUN_165__(j);
			// [Loop Continue]
			goto J0xB0;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1B;
	}
	// End:0x27E
	if(__NFUN_151__(TeleportedPawns.Length, 0))
	{
		TeleportedPawns.Remove(0, TeleportedPawns.Length);
	}
	return;
}
