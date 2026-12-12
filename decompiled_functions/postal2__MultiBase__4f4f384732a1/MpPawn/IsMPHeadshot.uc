Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.IsMPHeadshot'
function IsMPHeadshot()
{
	local @NULL HitLocation;

	// End:0x9B
	if(__NFUN_119__(myHead, none))
	{
		headloc = GetBoneCoords('MALE01 head').Origin;
		// End:0x46
		if(__NFUN_153__(int(ViewPitch), 128))
		{
			viewpitchdist = __NFUN_147__(256, int(ViewPitch));			
		}
		else
		{
			viewpitchdist = int(ViewPitch);
		}
		__NFUN_185__(headloc.Z, __NFUN_171__(float(viewpitchdist), 0.2800000));
		Dist = __NFUN_175__(headloc.Z, HitLocation.Z);
		// End:0x9B
		if(__NFUN_176__(__NFUN_186__(Dist), float(9)))
		{
			return true;
		}
	}
	return false;
	return;
}
