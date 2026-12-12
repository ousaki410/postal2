Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireMatch.SurfaceHit'
function SurfaceHit()
{
	local @NULL HitNormal;

	speed = __NFUN_225__(Velocity);
	bHitSomething = true;
	// End:0x46
	if(__NFUN_130__(__NFUN_176__(speed, float(60)), __NFUN_177__(HitNormal.Z, 0.7000000)))
	{
		__NFUN_3970__(0);
		bBounce = false;
	}
	CollisionLocation = Location;
	// End:0x63
	if(__NFUN_281__('Expanding'))
	{
		__NFUN_113__('Burning');
	}
	return;
}
