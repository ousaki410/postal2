Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.UrineAttack.Timer'
function Timer()
{
	// End:0x84
	if(__NFUN_154__(int(VendACure.PawnInitialState), int(12)))
	{
		// End:0x44
		if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
		{
			__NFUN_113__('HoldPosition');			
		}
		else
		{
			// End:0x7A
			if(__NFUN_130__(__NFUN_548__(Enemy.Location, Pawn.Location), IsEnemyInFiringRange()))
			{
				PerformAttack();				
			}
			else
			{
				__NFUN_113__('WatchEnemy');
			}
		}		
	}
	else
	{
		// End:0xAF
		if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
		{
			__NFUN_113__('Idle');			
		}
		else
		{
			// End:0xC2
			if(IsEnemyInMeleeRange())
			{
				__NFUN_113__('AttackEnemy');				
			}
			else
			{
				// End:0xF8
				if(__NFUN_130__(__NFUN_548__(Enemy.Location, Pawn.Location), IsEnemyInFiringRange()))
				{
					PerformAttack();					
				}
				else
				{
					__NFUN_113__('MoveToEnemy');
				}
			}
		}
	}
	return;
}
