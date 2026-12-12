Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.FitToSlope'
function FitToSlope()
{
	local @NULL HitNormal;

	OldHitNormal = HitNormal;
	planecross = __NFUN_220__(HitNormal, __NFUN_226__(VolumeGravityVector));
	downvect = __NFUN_220__(HitNormal, __NFUN_226__(planecross));
	OldVel = __NFUN_226__(Velocity);
	Acc = __NFUN_213__(__NFUN_219__(VolumeGravityVector, downvect), downvect);
	// End:0x6C
	if(bDoSpawn)
	{
		return SpawnStreak();		
	}
	else
	{
		return none;
	}
	return;
}
