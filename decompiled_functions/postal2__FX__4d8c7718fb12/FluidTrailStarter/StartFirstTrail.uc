Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.StartFirstTrail'
function StartFirstTrail()
{
	local @NULL OldNormal;

	// End:0x26
	if(__NFUN_119__(FeederOwner, none))
	{
		FeederVel = __NFUN_213__(0.3000000, FeederOwner.StarterCollisionVel);
	}
	NextPos = __NFUN_216__(Location, __NFUN_213__(float(200), OldNormal));
	PrevPos = __NFUN_215__(Location, __NFUN_213__(UseColRadius, OldNormal));
	// End:0xF6
	if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, Location, false), none))
	{
		OldLocation = Location;
		__NFUN_267__(__NFUN_215__(HitPos, __NFUN_213__(float(5), HitNormal)));
		FitToSlope(HitNormal, true);
		__NFUN_223__(Velocity, __NFUN_213__(__NFUN_186__(__NFUN_219__(HitNormal, FeederVel)), HitNormal));
		Velocity = __NFUN_215__(FeederVel, Velocity);
		__NFUN_223__(Velocity, __NFUN_212__(Acc, 0.1000000));
		OldVel = Velocity;
		return SpawnedFluid;		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(string(self), " no hit "));
		__NFUN_279__();
		return none;
	}
	return;
}
