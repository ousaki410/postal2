Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.InfiniteWishesBackfire.Tick'
event Tick()
{
	local float DeltaTime;

	MiniDudeElapsedTime = __NFUN_244__(__NFUN_174__(MiniDudeElapsedTime, DeltaTime), MiniDudeThirdPersonViewTime);
	// End:0x35
	if(__NFUN_180__(MiniDudeElapsedTime, MiniDudeThirdPersonViewTime))
	{
		SetFreeCamera(false);
		UsedUp();
	}
	return;
}
