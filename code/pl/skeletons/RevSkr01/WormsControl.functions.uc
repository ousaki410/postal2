// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr01.u

// obj decompile RevSkr01.WormsControl.Testterrain

function Testterrain()
{
	local @NULL P;

	// End:0x6D
	if(__NFUN_154__(int(P.Physics), int(11)))
	{
		Tr = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(P.Location, vect(0.0000000, 0.0000000, 100.0000000)), P.Location, false);
		// End:0x6A
		if(__NFUN_119__(TerrainInfo(Tr), none))
		{
			return true;
		}		
	}
	else
	{
		Tr = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(P.Location, vect(0.0000000, 0.0000000, 110.0000000)), P.Location, true);
		// End:0xBE
		if(__NFUN_119__(TerrainInfo(Tr), none))
		{
			return true;
		}
	}
	return;
}

// obj decompile RevSkr01.WormsControl.Tick

simulated function Tick()
{
	local float DeltaTime;

	// End:0x49
	if(__NFUN_130__(__NFUN_177__(Level.TimeSeconds, __NFUN_174__(ct, float(5))), __NFUN_150__(chanse, 40)))
	{
		__NFUN_161__(chanse, 5);
		ct = Level.TimeSeconds;
	}
	// End:0x1A1
	if(__NFUN_177__(Level.TimeSeconds, __NFUN_174__(ot, float(1))))
	{
		// End:0x18C
		foreach __NFUN_304__(Class'Engine.Pawn', P)
		{
			// End:0x18B
			if(__NFUN_130__(__NFUN_119__(P, none), Testterrain(P)))
			{
				SpawnLoc = generatelocation();
				__NFUN_184__(SpawnLoc.X, P.Location.X);
				__NFUN_184__(SpawnLoc.Y, P.Location.Y);
				// End:0x18B
				if(__NFUN_130__(__NFUN_152__(maxworm, 10), __NFUN_150__(__NFUN_167__(100), chanse)))
				{
					nW = __NFUN_278__(Class'RevSkr01.BigWormSkr',,, SpawnLoc);
					locd = P.Location;
					locd.Z = Location.Z;
					// End:0x15F
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(SpawnLoc, locd)), float(2500)))
					{
						nW.huntingmode = 1;
					}
					nW.Victim = P;
					nW.WC = self;
					__NFUN_161__(maxworm, 1);
				}
			}			
		}		
		ot = Level.TimeSeconds;
	}
	return;
}

// obj decompile RevSkr01.WormsControl.generatelocation

function generatelocation()
{
	local @NULL ReturnValue;

	Result.X = __NFUN_174__(__NFUN_169__(maxradius), float(__NFUN_167__(int(__NFUN_171__(maxradius, float(2))))));
	Result.Y = __NFUN_174__(__NFUN_169__(maxradius), float(__NFUN_167__(int(__NFUN_171__(maxradius, float(2))))));
	Result.Z = Location.Z;
	return Result;
	return;
}
