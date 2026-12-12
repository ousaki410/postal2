Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.AttackTarget.DecideAttack'
function DecideAttack()
{
	local float Dist;

	// End:0x39C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_129__(Attacker.bDeleteMe)), __NFUN_151__(Attacker.Health, 0)))
	{
		// End:0x54
		if(ZPawn.bFloating)
		{
			FindGroundAgain(StateChange);
		}
		// End:0x399
		if(__NFUN_154__(int(StateChange), 0))
		{
			Dist = __NFUN_225__(__NFUN_216__(Attacker.Location, ZPawn.Location));
			// End:0x2FB
			if(__NFUN_176__(Dist, ZPawn.AttackRange.Max))
			{
				// End:0x18A
				if(__NFUN_176__(Dist, ZPawn.AttackRange.Min))
				{
					userand = __NFUN_195__();
					// End:0x12C
					if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_129__(ZPawn.bMissingLegParts), ZPawn.bFloating), ZPawn.HasBothArms()), __NFUN_176__(userand, 0.3330000)))
					{
						GotoStateSave('BigSmash');
						bswiped = true;						
					}
					else
					{
						// End:0x165
						if(__NFUN_130__(__NFUN_176__(userand, 0.5000000), ZPawn.HasLeftArm()))
						{
							GotoStateSave('SwipeLeft');
							bswiped = true;							
						}
						else
						{
							// End:0x18A
							if(ZPawn.HasRightArm())
							{
								GotoStateSave('SwipeRight');
								bswiped = true;
							}
						}
					}
				}
				// End:0x2F8
				if(__NFUN_129__(bswiped))
				{
					// End:0x1FE
					if(__NFUN_130__(__NFUN_130__(__NFUN_176__(Dist, __NFUN_171__(float(2), ZPawn.AttackRange.Min)), ZPawn.HasLeftArm()), ZPawn.HasRightArm()))
					{
						vomitf = __NFUN_171__(0.2500000, ZPawn.VomitFreq);						
					}
					else
					{
						vomitf = ZPawn.VomitFreq;
					}
					// End:0x22C
					if(__NFUN_178__(__NFUN_195__(), vomitf))
					{
						GotoStateSave('VomitAttack');						
					}
					else
					{
						// End:0x267
						if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
						{
							SetNextState('AttackTarget');
							GotoStateSave('TurretWait');							
						}
						else
						{
							SetNextState('AttackTarget');
							SetEndGoal(Attacker, 70.0000000);
							// End:0x2CA
							if(__NFUN_132__(__NFUN_132__(ZPawn.bIsDeathCrawling, ZPawn.bWantsToDeathCrawl), ZPawn.bMissingLegParts))
							{
								GotoStateSave('CrawlToAttacker');								
							}
							else
							{
								// End:0x2ED
								if(__NFUN_176__(__NFUN_195__(), ZPawn.ChargeFreq))
								{
									GotoStateSave('RunToAttacker');									
								}
								else
								{
									GotoStateSave('WalkToAttacker');
								}
							}
						}
					}
				}				
			}
			else
			{
				SetNextState('AttackTarget');
				// End:0x336
				if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
				{
					GotoStateSave('TurretWait');					
				}
				else
				{
					SetEndGoal(Attacker, 70.0000000);
					// End:0x38E
					if(__NFUN_132__(__NFUN_132__(ZPawn.bIsDeathCrawling, ZPawn.bWantsToDeathCrawl), ZPawn.bMissingLegParts))
					{
						GotoStateSave('CrawlToAttacker');						
					}
					else
					{
						GotoStateSave('WalkToAttacker');
					}
				}
			}
		}		
	}
	else
	{
		SetAttacker(none);
		// End:0x3D3
		if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
		{
			GotoStateSave('ActAsTurret');			
		}
		else
		{
			GotoStateSave('Thinking');
		}
	}
	return;
}
