Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonMeleeController.IsEnemyDead'
function IsEnemyDead()
{
	local bool ReturnValue;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Enemy), none), P2MoCapPawn(Enemy).bIsDeathCrawling))
	{
		return true;
	}
	return __NFUN_132__(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)), IsPlayerInCutscene(Enemy));
	return;
}
