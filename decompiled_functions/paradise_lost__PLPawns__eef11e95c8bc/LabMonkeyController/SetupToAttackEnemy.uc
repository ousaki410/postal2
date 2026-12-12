Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.SetupToAttackEnemy'
function SetupToAttackEnemy()
{
	PlaySpotSound();
	FiringRadius = RandRange(EnemyFiringRange.Min, EnemyFiringRange.Max);
	// End:0x52
	if(__NFUN_130__(__NFUN_119__(FormationAnchor, none), __NFUN_119__(Enemy, none)))
	{
		FormationAnchor.SetTarget(Enemy);
	}
	// End:0x72
	if(__NFUN_132__(ShouldMoveToEnemy(), __NFUN_129__(HasLineOfSightToEnemy())))
	{
		__NFUN_113__('MoveToEnemy');		
	}
	else
	{
		__NFUN_113__('AttackEnemy');
	}
	return;
}
