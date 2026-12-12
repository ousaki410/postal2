Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.GrowDick.Tick'
event Tick()
{
	local float DeltaTime;

	DickGrowElapsedTime = __NFUN_244__(__NFUN_174__(DickGrowElapsedTime, DeltaTime), DickGrowTime);
	InterpPct = __NFUN_172__(DickGrowElapsedTime, DickGrowTime);
	InterpDif = __NFUN_175__(DickGrowSize, Dick.default.CensorBarScale);
	Dick.SetCensorBarScale(__NFUN_174__(Dick.default.CensorBarScale, __NFUN_171__(InterpPct, InterpDif)));
	// End:0x8D
	if(__NFUN_180__(DickGrowElapsedTime, WishTimeRemaining))
	{
		SetFreeCamera(false);
		UsedUp();
	}
	return;
}
