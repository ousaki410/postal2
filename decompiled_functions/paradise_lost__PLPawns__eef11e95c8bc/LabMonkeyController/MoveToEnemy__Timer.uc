Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.MoveToEnemy.Timer'
function Timer()
{
	// End:0x43
	if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Enemy, none), __NFUN_152__(Enemy.Health, 0)), __NFUN_114__(Enemy, none)), ShouldAbandonEnemy()))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x5E
		if(__NFUN_130__(HasReachedEnemy(), HasLineOfSightToEnemy()))
		{
			__NFUN_113__('AttackEnemy');
		}
	}
	return;
}
