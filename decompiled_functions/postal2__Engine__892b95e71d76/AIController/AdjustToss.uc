Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AIController.AdjustToss'
function AdjustToss()
{
	local @NULL TossedAmmunition;

	// End:0x2A
	if(__NFUN_179__(Pawn.PhysicsVolume.Gravity.Z, float(0)))
	{
		return 0.0000000;
	}
	RecommendedVector = TossedAmmunition.ProjectileClass.static.GetTossVelocity(Pawn, rot(0, 0, 0));
	StartVelZ = RecommendedVector.Z;
	RecommendedVector.Z = 0.0000000;
	Dir2D = __NFUN_216__(End, Start);
	Dir2D.Z = 0.0000000;
	Dist2D = __NFUN_225__(Dir2D);
	ReachTime = __NFUN_172__(Dist2D, __NFUN_225__(RecommendedVector));
	EndZ = __NFUN_175__(__NFUN_172__(StartVelZ, ReachTime), __NFUN_171__(__NFUN_171__(0.2500000, Pawn.PhysicsVolume.Gravity.Z), ReachTime));
	return __NFUN_244__(__NFUN_171__(-1.0000000, EndZ), Dist2D);
	return;
}
