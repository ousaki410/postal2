Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetProjectileTrajectory'
function GetProjectileTrajectory()
{
	local @NULL projStart;

	// End:0x49
	if(__NFUN_129__(CanHitTargetWithProjectile(projStart, ProjEnd, projSpeed, Gravity)))
	{
		ReturnTrajectory = Rotator(__NFUN_216__(ProjEnd, projStart));
		ReturnTrajectory.Pitch = 8192;
		return ReturnTrajectory;
	}
	LatStart = projStart;
	LatStart.Z = 0.0000000;
	LatEnd = ProjEnd;
	LatEnd.Z = 0.0000000;
	dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
	dy = __NFUN_175__(ProjEnd.Z, projStart.Z);
	// End:0x227
	if(bLeadTarget)
	{
		LowerLatSpeed = __NFUN_171__(__NFUN_188__(__NFUN_172__(float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, true)), 16384.0000000)), projSpeed);
		HigherLatSpeed = __NFUN_171__(__NFUN_188__(__NFUN_172__(float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, false)), 16384.0000000)), projSpeed);
		// End:0x153
		if(bUseHigherArc)
		{
			LeadTargetLocation = __NFUN_215__(ProjEnd, __NFUN_212__(TargetVelocity, __NFUN_172__(__NFUN_225__(__NFUN_216__(ProjEnd, projStart)), HigherLatSpeed)));			
		}
		else
		{
			LeadTargetLocation = __NFUN_215__(ProjEnd, __NFUN_212__(TargetVelocity, __NFUN_172__(__NFUN_225__(__NFUN_216__(ProjEnd, projStart)), LowerLatSpeed)));
		}
		// End:0x1C5
		if(__NFUN_129__(CanHitTargetWithProjectile(projStart, LeadTargetLocation, projSpeed, Gravity)))
		{
			ReturnTrajectory = Rotator(__NFUN_216__(LeadTargetLocation, projStart));
			ReturnTrajectory.Pitch = 8192;
			return ReturnTrajectory;
		}
		LatEnd = LeadTargetLocation;
		LatEnd.Z = 0.0000000;
		dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
		dy = __NFUN_175__(LeadTargetLocation.Z, projStart.Z);
		ReturnTrajectory = Rotator(__NFUN_216__(LeadTargetLocation, projStart));		
	}
	else
	{
		ReturnTrajectory = Rotator(__NFUN_216__(ProjEnd, projStart));
	}
	LowerTrajectoryPitch = float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, true));
	HigherTrajectoryPitch = float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, false));
	// End:0x29F
	if(bUseHigherArc)
	{
		ReturnTrajectory.Pitch = int(HigherTrajectoryPitch);		
	}
	else
	{
		ReturnTrajectory.Pitch = int(LowerTrajectoryPitch);
	}
	// End:0x2DB
	if(__NFUN_130__(bUseUpwardArc, __NFUN_176__(LowerTrajectoryPitch, float(0))))
	{
		ReturnTrajectory.Pitch = int(HigherTrajectoryPitch);
	}
	__NFUN_161__(ReturnTrajectory.Pitch, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	__NFUN_162__(ReturnTrajectory.Pitch, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	__NFUN_161__(ReturnTrajectory.Yaw, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	__NFUN_162__(ReturnTrajectory.Yaw, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	return ReturnTrajectory;
	return;
}
