Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AIController.GetFacingDirection'
function GetFacingDirection()
{
	local int ReturnValue;

	Focus2D = FocalPoint;
	Focus2D.Z = 0.0000000;
	Loc2D = Pawn.Location;
	Loc2D.Z = 0.0000000;
	Dest2D = Destination;
	Dest2D.Z = 0.0000000;
	LookDir = __NFUN_226__(__NFUN_216__(Focus2D, Loc2D));
	Dir = __NFUN_226__(__NFUN_216__(Dest2D, Loc2D));
	strafeMag = __NFUN_219__(LookDir, Dir);
	Y = __NFUN_220__(LookDir, vect(0.0000000, 0.0000000, 1.0000000));
	// End:0xE6
	if(__NFUN_176__(__NFUN_219__(Y, __NFUN_216__(Dest2D, Loc2D)), float(0)))
	{
		return int(__NFUN_174__(float(49152), __NFUN_171__(float(16384), strafeMag)));		
	}
	else
	{
		return int(__NFUN_175__(float(16384), __NFUN_171__(float(16384), strafeMag)));
	}
	return;
}
