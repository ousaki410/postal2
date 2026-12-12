Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.MovedByExcessQuantity'
function MovedByExcessQuantity()
{
	local @NULL HitNormal;

	forwardvec = HitNormal;
	forwardvec.Z = 0.0000000;
	rightvec = __NFUN_220__(__NFUN_226__(forwardvec), HitNormal);
	addvel = __NFUN_226__(__NFUN_220__(HitNormal, __NFUN_226__(rightvec)));
	__NFUN_221__(addvel, float(30));
	__NFUN_223__(Velocity, addvel);
	return;
}
