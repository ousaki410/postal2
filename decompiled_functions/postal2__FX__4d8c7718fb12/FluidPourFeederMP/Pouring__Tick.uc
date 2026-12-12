Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeederMP.Pouring.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x181
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		// End:0x6A
		if(__NFUN_130__(__NFUN_119__(Base, none), __NFUN_114__(Pawn(Base), none)))
		{
			userot = Base.Rotation;
			Dir = Vector(userot);
			SetDir(Location, Dir);			
		}
		else
		{
			// End:0x181
			if(__NFUN_130__(__NFUN_119__(Pawn(Owner), none), __NFUN_129__(Pawn(Owner).bDeleteMe)))
			{
				// End:0xF3
				if(__NFUN_119__(AnimalPawn(Owner), none))
				{
					checkcoords = Owner.GetBoneCoords('Bip01 pelvis');
					__NFUN_267__(checkcoords.Origin);
					SetDir(checkcoords.Origin, __NFUN_211__(checkcoords.XAxis));
					__NFUN_298__(Owner);					
				}
				else
				{
					OwnerPitch = float(__NFUN_144__(int(Pawn(Owner).ViewPitch), 256));
					// End:0x136
					if(__NFUN_177__(OwnerPitch, float(32768)))
					{
						__NFUN_185__(OwnerPitch, float(65536));
					}
					userot = Owner.Rotation;
					userot.Pitch = int(OwnerPitch);
					Dir = Vector(userot);
					SetDir(Location, Dir);
					__NFUN_298__(Owner);
				}
			}
		}
	}
	global.Tick(DeltaTime);
	return;
}
