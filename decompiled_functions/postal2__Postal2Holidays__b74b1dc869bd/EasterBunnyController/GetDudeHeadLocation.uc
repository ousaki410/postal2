Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GetDudeHeadLocation'
function GetDudeHeadLocation()
{
	local @NULL ReturnValue;

	HumiliationDir = __NFUN_226__(__NFUN_216__(PostalDude.myHead.Location, Pawn.Location));
	StartTrace = __NFUN_215__(PostalDude.myHead.Location, vect(0.0000000, 0.0000000, 256.0000000));
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -512.0000000));
	Other = __NFUN_277__(DudeHeadLoc, HitNormal, EndTrace, StartTrace, false);
	// End:0xE1
	if(__NFUN_119__(Other, none))
	{
		__NFUN_184__(DudeHeadLoc.Z, Pawn.CollisionHeight);
		__NFUN_223__(DudeHeadLoc, __NFUN_212__(__NFUN_212__(HumiliationDir, Pawn.CollisionRadius), 1.5000000));
		return DudeHeadLoc;
	}
	return vect(0.0000000, 0.0000000, 0.0000000);
	return;
}
