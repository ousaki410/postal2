Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.AttackTarget.DecideAttack'
function DecideAttack()
{
	local byte StateChange;

	// End:0x19B
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_129__(Attacker.bDeleteMe)), __NFUN_151__(Attacker.Health, 0)))
	{
		CheckToMakeMoreHeads(StateChange);
		// End:0x198
		if(__NFUN_154__(int(StateChange), 0))
		{
			Dist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
			// End:0x172
			if(__NFUN_177__(Dist, MyPawn.AttackRange.Min))
			{
				// End:0x101
				if(__NFUN_176__(__NFUN_195__(), AttackFreq))
				{
					// End:0xC0
					if(__NFUN_176__(__NFUN_195__(), LeftShotFreq))
					{
						GotoStateSave('ShootWithLeft');
						StateChange = 1;						
					}
					else
					{
						// End:0xE2
						if(__NFUN_176__(__NFUN_195__(), RightShotFreq))
						{
							GotoStateSave('ShootWithRight');
							StateChange = 1;							
						}
						else
						{
							// End:0x101
							if(__NFUN_176__(__NFUN_195__(), TeatShootFreq))
							{
								GotoStateSave('DoTeatShoot');
								StateChange = 1;
							}
						}
					}
				}
				// End:0x16F
				if(__NFUN_154__(int(StateChange), 0))
				{
					// End:0x149
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						// End:0x130
						if(__NFUN_129__(PickRandomDest()))
						{
							UseNearestPathNode(2048.0000000);
						}
						SetNextState('AttackTarget');
						GotoStateSave('WalkToTarget');						
					}
					else
					{
						SetNextState('AttackTarget');
						SetEndGoal(Attacker, 300.0000000);
						GotoStateSave('WalkToAttacker');
					}
				}				
			}
			else
			{
				SetNextState('AttackTarget');
				SetEndGoal(Attacker, 300.0000000);
				GotoStateSave('WalkToAttacker');
			}
		}		
	}
	else
	{
		SetAttacker(none);
		GotoStateSave('Thinking');
	}
	return;
}
