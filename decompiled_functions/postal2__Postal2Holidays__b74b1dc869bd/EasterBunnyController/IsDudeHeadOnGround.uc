Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.IsDudeHeadOnGround'
function IsDudeHeadOnGround()
{
	local bool ReturnValue;

	StartTrace = PostalDude.myHead.Location;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -64.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	return __NFUN_119__(Other, none);
	return;
}
