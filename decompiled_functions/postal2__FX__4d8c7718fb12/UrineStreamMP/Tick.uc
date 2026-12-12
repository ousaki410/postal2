Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrineStreamMP.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x2F
	if(__NFUN_132__(__NFUN_114__(Pawn(Owner), none), Pawn(Owner).bDeleteMe))
	{
		__NFUN_279__();		
	}
	else
	{
		OwnerPitch = float(__NFUN_144__(int(Pawn(Owner).ViewPitch), 256));
		// End:0x72
		if(__NFUN_177__(OwnerPitch, float(32768)))
		{
			__NFUN_185__(OwnerPitch, float(65536));
		}
		userot = Owner.Rotation;
		userot.Pitch = int(OwnerPitch);
		Dir = Vector(userot);
		SetDir(Location, Dir);
		// End:0xE7
		if(__NFUN_129__(Pawn(Owner).bSteadyFiring))
		{
			__NFUN_165__(ReadyToDie);
			// End:0xE4
			if(__NFUN_153__(ReadyToDie, 8))
			{
				__NFUN_279__();
			}			
		}
		else
		{
			ReadyToDie = 0;
		}
	}
	return;
}
