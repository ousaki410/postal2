Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeeder.ServerSetDir'
function ServerSetDir()
{
	local @NULL newloc;

	__NFUN_267__(newloc);
	CollisionStart = newloc;
	Dir = __NFUN_226__(startdir);
	usevelmag = __NFUN_225__(MyOwner.Velocity);
	// End:0x6F
	if(__NFUN_177__(usevelmag, float(0)))
	{
		addzmag = __NFUN_172__(__NFUN_171__(30.0000000, __NFUN_219__(MyOwner.Velocity, Dir)), usevelmag);		
	}
	else
	{
		addzmag = 0.0000000;
	}
	__NFUN_184__(addzmag, InitialSpeedZPlus);
	OwnerVel = __NFUN_213__(-0.8000000, MyOwner.Velocity);
	CollisionVelocity = __NFUN_216__(__NFUN_213__(InitialPourSpeed, Dir), OwnerVel);
	__NFUN_184__(CollisionVelocity.Z, addzmag);
	__NFUN_223__(Dir, VaryDir);
	Dir = __NFUN_226__(startdir);
	HittingOwner(Dir);
	// End:0xFE
	if(bInitArc)
	{
		EstimateArc();
	}
	return;
}
