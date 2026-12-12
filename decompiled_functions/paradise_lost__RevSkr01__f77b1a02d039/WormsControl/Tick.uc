Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.WormsControl.Tick'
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
