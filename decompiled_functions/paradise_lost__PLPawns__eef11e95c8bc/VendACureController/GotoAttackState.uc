Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.GotoAttackState'
function GotoAttackState()
{
	// End:0x46
	if(__NFUN_176__(__NFUN_195__(), RangedAttackBias))
	{
		// End:0x1F
		if(IsEnemyInFiringRange())
		{
			__NFUN_113__('UrineAttack');			
		}
		else
		{
			DestinationNode = GetClosestPathnode(Enemy, true);
			// End:0x43
			if(__NFUN_119__(DestinationNode, none))
			{
				__NFUN_113__('MoveToRangedEnemy');
			}
		}		
	}
	else
	{
		// End:0x59
		if(ShouldMoveToEnemy())
		{
			__NFUN_113__('MoveToEnemy');			
		}
		else
		{
			__NFUN_113__('AttackEnemy');
		}
	}
	return;
}
