Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikaze.PlayBombBeepSound'
function PlayBombBeepSound()
{
	// End:0x20
	if(__NFUN_119__(BombBeepSound, none))
	{
		__NFUN_264__(BombBeepSound, 1, 1.0000000, false, 300.0000000);
	}
	// End:0x59
	if(__NFUN_119__(BombBeepMarker, none))
	{
		BombBeepMarker.static.NotifyControllersStatic(Level, BombBeepMarker, self, self, BombBeepMarker.default.CollisionRadius, Location);
	}
	return;
}
