Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PotentialClimbWatcher.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x3F
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Owner, none), Owner.bDeleteMe), __NFUN_129__(Pawn(Owner).CanGrabLadder())))
	{
		__NFUN_279__();
		return;
	}
	PawnRot = Owner.Rotation;
	PawnRot.Pitch = 0;
	// End:0xDB
	foreach Owner.__NFUN_307__(Class'Engine.LadderVolume', L)
	{
		// End:0xDA
		if(L.Encompasses(Owner))
		{
			// End:0xD2
			if(__NFUN_177__(__NFUN_219__(Vector(PawnRot), L.LookDir), 0.9000000))
			{
				Pawn(Owner).ClimbLadder(L);
				__NFUN_279__();				
				return;
				// End:0xDA
				continue;
			}
			bFound = true;
		}		
	}	
	// End:0xEA
	if(__NFUN_129__(bFound))
	{
		__NFUN_279__();
	}
	return;
}
