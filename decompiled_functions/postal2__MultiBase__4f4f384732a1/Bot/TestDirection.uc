Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TestDirection'
function TestDirection()
{
	local @NULL Dir;

	pick = __NFUN_212__(Dir, __NFUN_174__(float(200), __NFUN_171__(float(__NFUN_144__(2, 200)), __NFUN_195__())));
	HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(__NFUN_215__(Pawn.Location, pick), __NFUN_213__(__NFUN_171__(1.5000000, Pawn.CollisionRadius), Dir)), Pawn.Location, false);
	// End:0xCE
	if(__NFUN_119__(HitActor, none))
	{
		pick = __NFUN_215__(HitLocation, __NFUN_212__(__NFUN_212__(__NFUN_216__(HitNormal, Dir), float(2)), Pawn.CollisionRadius));
		// End:0xCB
		if(__NFUN_129__(__NFUN_548__(pick, Pawn.Location)))
		{
			return false;
		}		
	}
	else
	{
		pick = __NFUN_215__(Pawn.Location, pick);
	}
	Dist = __NFUN_216__(pick, Pawn.Location);
	// End:0x12D
	if(__NFUN_154__(int(Pawn.Physics), int(1)))
	{
		Dist.Z = 0.0000000;
	}
	return __NFUN_177__(__NFUN_225__(Dist), float(200));
	return;
}
