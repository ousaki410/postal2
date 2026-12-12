Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.NearWall'
function NearWall()
{
	local float walldist;

	LookDir = Vector(Rotation);
	ViewSpot = __NFUN_215__(Pawn.Location, __NFUN_213__(Pawn.BaseEyeHeight, vect(0.0000000, 0.0000000, 1.0000000)));
	ViewDist = __NFUN_212__(LookDir, walldist);
	HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(ViewSpot, ViewDist), ViewSpot, false);
	// End:0x84
	if(__NFUN_114__(HitActor, none))
	{
		return false;
	}
	ViewDist = __NFUN_212__(__NFUN_226__(__NFUN_220__(HitNormal, vect(0.0000000, 0.0000000, 1.0000000))), walldist);
	// End:0xC1
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		__NFUN_221__(ViewDist, float(-1));
	}
	Focus = none;
	// End:0xFC
	if(__NFUN_548__(__NFUN_215__(ViewSpot, ViewDist), ViewSpot))
	{
		FocalPoint = __NFUN_215__(Pawn.Location, ViewDist);
		return true;
	}
	// End:0x130
	if(__NFUN_548__(__NFUN_216__(ViewSpot, ViewDist), ViewSpot))
	{
		FocalPoint = __NFUN_216__(Pawn.Location, ViewDist);
		return true;
	}
	FocalPoint = __NFUN_216__(Pawn.Location, __NFUN_212__(LookDir, float(300)));
	return true;
	return;
}
