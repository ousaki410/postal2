Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.SpawnDashTrailEmitter'
function SpawnDashTrailEmitter()
{
	local @NULL DashFire;

	// End:0x9F
	if(__NFUN_130__(bUseSuperAttacks, __NFUN_119__(DashFireEmitter, none)))
	{
		DashFire = __NFUN_278__(DashFireEmitter,,, __NFUN_215__(Pawn.Location, DashFireEmitterOffset));
		// End:0x9C
		if(__NFUN_119__(DashFire, none))
		{
			DashFire.__NFUN_113__('Burning');
			DashFire.LifeSpan = DashFireEmitterBurnTime;
			DashFire.__NFUN_280__(__NFUN_175__(DashFireEmitterBurnTime, __NFUN_174__(DashFire.FadeTime, DashFire.WaitAfterFadeTime)), false);
		}		
	}
	else
	{
		// End:0xC9
		if(__NFUN_119__(DashSmokeEmitter, none))
		{
			__NFUN_278__(DashSmokeEmitter,,, __NFUN_215__(Pawn.Location, DashFireEmitterOffset));
		}
	}
	return;
}
