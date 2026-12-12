Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.DrawFootprint'
function DrawFootprint()
{
	local bool bJump;

	i = 0;
	J0x07:

	// End:0xF3 [Loop If]
	if(__NFUN_130__(__NFUN_150__(i, Footprints.Length), __NFUN_114__(Spawned, none)))
	{
		// End:0xE9
		if(__NFUN_154__(int(Footprints[i].SurfaceType), int(SurfaceType)))
		{
			// End:0x93
			if(__NFUN_130__(__NFUN_119__(Footprints[i].FootprintClassRight, none), __NFUN_132__(bRightFoot, bJump)))
			{
				Spawned = __NFUN_278__(Footprints[i].FootprintClassRight, self,, Location, Rotation);
			}
			// End:0xE6
			if(__NFUN_130__(__NFUN_119__(Footprints[i].FootprintClassLeft, none), __NFUN_132__(__NFUN_129__(bRightFoot), bJump)))
			{
				Spawned = __NFUN_278__(Footprints[i].FootprintClassLeft, self,, Location, Rotation);
			}
			// [Explicit Break]
			goto J0xF3;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xF3:

	// End:0x11A
	if(__NFUN_130__(__NFUN_119__(Spawned, none), __NFUN_129__(bJump)))
	{
		bRightFoot = __NFUN_129__(bRightFoot);
	}
	return;
}
