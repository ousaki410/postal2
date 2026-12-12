Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ForceMoveLatent.StillTicking'
function StillTicking()
{
	local @NULL C;

	NewPos = __NFUN_215__(C.Pawn.Location, __NFUN_212__(__NFUN_212__(Vector(C.Pawn.Rotation), DeltaTime), Velocity));
	C.Pawn.__NFUN_267__(NewPos);
	__NFUN_184__(TimeElapsed, DeltaTime);
	// End:0x15A
	if(__NFUN_179__(TimeElapsed, MoveTime))
	{
		C.Pawn.__NFUN_3970__(0);
		C.Pawn.__NFUN_262__(C.Pawn.default.bCollideActors, C.Pawn.default.bBlockActors, C.Pawn.default.bBlockPlayers);
		C.Pawn.bCollideWorld = C.Pawn.default.bCollideWorld;
		C.CurrentAction = none;
		__NFUN_165__(C.ActionNum);
		C.__NFUN_113__('Scripting', 'Begin');
		return false;		
	}
	else
	{
		C.Pawn.__NFUN_3970__(0);
		return true;
	}
	return;
}
