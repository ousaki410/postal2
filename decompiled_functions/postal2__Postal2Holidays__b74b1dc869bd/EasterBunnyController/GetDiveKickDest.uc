Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GetDiveKickDest'
function GetDiveKickDest()
{
	local @NULL ReturnValue;

	StartTrace = PostalDude.Location;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -1024.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	// End:0x80
	if(__NFUN_119__(Other, none))
	{
		__NFUN_184__(HitLocation.Z, __NFUN_172__(Pawn.CollisionHeight, float(2)));
		return HitLocation;		
	}
	else
	{
		return PostalDude.Location;
	}
	return;
}
