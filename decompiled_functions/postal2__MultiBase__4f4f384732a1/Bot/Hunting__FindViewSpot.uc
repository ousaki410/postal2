Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Hunting.FindViewSpot'
function FindViewSpot()
{
	local bool ReturnValue;

	__NFUN_229__(Rotation, X, Y, Z);
	bAlwaysTry = bFrustrated;
	bFrustrated = false;
	// End:0x9E
	if(__NFUN_548__(Enemy.Location, __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_213__(float(2), Y), Pawn.CollisionRadius))))
	{
		Destination = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_213__(2.5000000, Y), Pawn.CollisionRadius));
		return true;
	}
	// End:0x111
	if(__NFUN_548__(Enemy.Location, __NFUN_216__(Pawn.Location, __NFUN_212__(__NFUN_213__(float(2), Y), Pawn.CollisionRadius))))
	{
		Destination = __NFUN_216__(Pawn.Location, __NFUN_212__(__NFUN_213__(2.5000000, Y), Pawn.CollisionRadius));
		return true;
	}
	// End:0x18F
	if(bAlwaysTry)
	{
		// End:0x15B
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			Destination = __NFUN_216__(Pawn.Location, __NFUN_212__(__NFUN_213__(2.5000000, Y), Pawn.CollisionRadius));			
		}
		else
		{
			Destination = __NFUN_216__(Pawn.Location, __NFUN_212__(__NFUN_213__(2.5000000, Y), Pawn.CollisionRadius));
		}
		return true;
	}
	return false;
	return;
}
