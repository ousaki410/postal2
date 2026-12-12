Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GetFinisherJumpHeight'
function GetFinisherJumpHeight()
{
	local float ReturnValue;

	HeightDif = __NFUN_245__(__NFUN_175__(PostalDude.Location.Z, Pawn.Location.Z), 0.0000000);
	StartTrace = Pawn.Location;
	EndTrace = StartTrace;
	__NFUN_184__(EndTrace.Z, __NFUN_174__(__NFUN_174__(FinisherAttack.UppercutHeight, HeightDif), __NFUN_172__(Pawn.CollisionHeight, float(2))));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	// End:0xF1
	if(__NFUN_119__(Other, none))
	{
		__NFUN_185__(HitLocation.Z, __NFUN_174__(float(32), __NFUN_172__(Pawn.CollisionHeight, float(2))));
		return __NFUN_225__(__NFUN_216__(HitLocation, Pawn.Location));		
	}
	else
	{
		return __NFUN_174__(FinisherAttack.UppercutHeight, HeightDif);
	}
	return;
}
