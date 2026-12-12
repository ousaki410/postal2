Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikazeController.IsValidSuicideBombTarget'
function IsValidSuicideBombTarget()
{
	local @NULL Other;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), P2MoCapPawn(Other).bIsDeathCrawling))
	{
		return false;
	}
	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(Enemy, none), __NFUN_114__(AWZombie(Other), none)), __NFUN_114__(AnimalPawn(Other), none)), __NFUN_114__(GaryGhost(Other), none)), __NFUN_151__(Other.Health, 0)), __NFUN_129__(IsPlayerInCutscene(Other)));
	return;
}
