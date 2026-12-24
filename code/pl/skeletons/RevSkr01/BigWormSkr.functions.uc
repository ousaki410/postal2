// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr01.u

// obj decompile RevSkr01.BigWormSkr.Startdestroytime

function Startdestroytime()
{
	local bool YN;

	// End:0x28
	if(__NFUN_243__(DestroyTime, YN))
	{
		DestroyTime = YN;
		__NFUN_280__(float(__NFUN_167__(10)), false);
	}
	return;
}

// obj decompile RevSkr01.BigWormSkr.Tick

simulated function Tick()
{
	local float DeltaTime;

	// End:0x35
	if(__NFUN_132__(__NFUN_114__(Victim, none), __NFUN_152__(Victim.Health, 0)))
	{
		__NFUN_162__(WC.maxworm, 1);
		__NFUN_279__();
	}
	// End:0x452
	if(__NFUN_177__(Level.TimeSeconds, __NFUN_174__(ot, 0.2000000)))
	{
		vloc = Victim.Location;
		vloc.Z = Location.Z;
		Dist = __NFUN_225__(__NFUN_216__(Location, vloc));
		Tr = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Location, vect(0.0000000, 0.0000000, -1000000.0000000)), Location, false);
		// End:0x2A7
		if(__NFUN_154__(huntingmode, 0))
		{
			// End:0x112
			if(__NFUN_177__(Dist, float(100)))
			{
				// End:0x10F
				if(__NFUN_130__(__NFUN_119__(TerrainInfo(Tr), none), WC.Testterrain(Victim)))
				{
					__NFUN_278__(wormruneffect,,, HitLocation);
				}				
			}
			else
			{
				// End:0x212
				if(__NFUN_130__(__NFUN_119__(TerrainInfo(Tr), none), WC.Testterrain(Victim)))
				{
					// End:0x17A
					if(__NFUN_155__(int(Victim.Physics), int(11)))
					{
						BW = __NFUN_278__(Class'RevSkr01.BigwormAttakActor',,, Victim.Location, Rotation);						
					}
					else
					{
						BW = __NFUN_278__(Class'RevSkr01.BigwormAttakActor',,, __NFUN_215__(Victim.Location, __NFUN_276__(vect(-100.0000000, 0.0000000, 0.0000000), Rotation)), Rotation);
					}
					BW.Victim = Victim;
					BW.WC = WC;
					BW.attakmode = 1;
					BW.PostNetBeginPlay();
					__NFUN_162__(WC.maxworm, 1);
					__NFUN_279__();					
				}
				else
				{
					huntingmode = 1;
				}
			}
			frot = Rotator(__NFUN_216__(Victim.Location, Location));
			frot.Pitch = 0;
			// End:0x279
			if(__NFUN_155__(int(Victim.Physics), int(11)))
			{
				Velocity = __NFUN_276__(vect(700.0000000, 0.0000000, 0.0000000), frot);				
			}
			else
			{
				Velocity = __NFUN_276__(vect(2000.0000000, 0.0000000, 0.0000000), frot);
			}
			__NFUN_299__(frot);
			DestroyTime = false;			
		}
		else
		{
			// End:0x3A5
			if(__NFUN_176__(Dist, float(100)))
			{
				// End:0x3A2
				if(__NFUN_130__(__NFUN_119__(TerrainInfo(Tr), none), WC.Testterrain(Victim)))
				{
					// End:0x31D
					if(__NFUN_155__(int(Victim.Physics), int(11)))
					{
						BW = __NFUN_278__(Class'RevSkr01.BigwormAttakActor',,, Victim.Location, Rotation);						
					}
					else
					{
						BW = __NFUN_278__(Class'RevSkr01.BigwormAttakActor',,, __NFUN_215__(Victim.Location, __NFUN_276__(vect(-100.0000000, 0.0000000, 0.0000000), Rotation)), Rotation);
					}
					BW.Victim = Victim;
					BW.WC = WC;
					BW.PostNetBeginPlay();
					__NFUN_162__(WC.maxworm, 1);
					__NFUN_279__();
				}				
			}
			else
			{
				// End:0x3EB
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(TerrainInfo(Tr), none), WC.Testterrain(Victim)), __NFUN_177__(Dist, float(2500))))
				{
					huntingmode = 0;					
				}
				else
				{
					Startdestroytime(true);
				}
			}
			frot = Rotator(__NFUN_216__(Victim.Location, Location));
			frot.Pitch = 0;
			Velocity = __NFUN_276__(vect(300.0000000, 0.0000000, 0.0000000), frot);
			__NFUN_299__(frot);
		}
		ot = Level.TimeSeconds;
	}
	return;
}

// obj decompile RevSkr01.BigWormSkr.Timer

function Timer()
{
	// End:0x1D
	if(DestroyTime)
	{
		__NFUN_162__(WC.maxworm, 1);
		__NFUN_279__();
	}
	return;
}
