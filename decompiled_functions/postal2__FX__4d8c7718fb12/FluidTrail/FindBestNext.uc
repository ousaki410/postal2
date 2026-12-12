Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.FindBestNext'
function FindBestNext()
{
	local @NULL StartPos;

	closedist = CollisionRadius;
	// End:0x89
	foreach __NFUN_310__(Class'BaseFX.Fluid', Victims, CollisionRadius, Location)
	{
		// End:0x88
		if(__NFUN_119__(Victims, self))
		{
			newdist = __NFUN_225__(__NFUN_216__(Victims.Location, Location));
			// End:0x88
			if(__NFUN_130__(__NFUN_176__(newdist, closedist), __NFUN_129__(Victims.bOnFire)))
			{
				PickFluid = Victims;
				closedist = newdist;
			}
		}		
	}	
	// End:0xAA
	if(__NFUN_119__(PickFluid, none))
	{
		PickFluid.SetAblaze(Location, true);
	}
	return;
}
