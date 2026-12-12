Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TacticalMove.EnemyNotVisible'
function EnemyNotVisible()
{
	// End:0x4C
	if(__NFUN_177__(Aggressiveness, RelativeStrength(Enemy)))
	{
		// End:0x45
		if(__NFUN_548__(Enemy.Location, LastSeeingPos))
		{
			bCanFire = false;
			__NFUN_113__('TacticalMove', 'RecoverEnemy');			
		}
		else
		{
			ChooseAttackMode(false);
		}
	}
	__NFUN_118__('EnemyNotVisible');
	return;
}
