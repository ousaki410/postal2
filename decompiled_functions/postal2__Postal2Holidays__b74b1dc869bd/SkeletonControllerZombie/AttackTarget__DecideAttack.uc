Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonControllerZombie.AttackTarget.DecideAttack'
function DecideAttack()
{
	local float Dist;

	// End:0x1E
	if(__NFUN_114__(SkeletonBase(Pawn), none))
	{
		SmashChance = 0.3330000;		
	}
	else
	{
		SmashChance = SkeletonBase(Pawn).AttackChanceSmash;
	}
	// End:0x3D3
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_129__(Attacker.bDeleteMe)), __NFUN_151__(Attacker.Health, 0)))
	{
		// End:0x8B
		if(ZPawn.bFloating)
		{
			FindGroundAgain(StateChange);
		}
		// End:0x3D0
		if(__NFUN_154__(int(StateChange), 0))
		{
			Dist = __NFUN_225__(__NFUN_216__(Attacker.Location, ZPawn.Location));
			// End:0x332
			if(__NFUN_176__(Dist, ZPawn.AttackRange.Max))
			{
				// End:0x1C1
				if(__NFUN_176__(Dist, ZPawn.AttackRange.Min))
				{
					userand = __NFUN_195__();
					// End:0x163
					if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_129__(ZPawn.bMissingLegParts), ZPawn.bFloating), ZPawn.HasBothArms()), __NFUN_176__(userand, SmashChance)))
					{
						GotoStateSave('BigSmash');
						bswiped = true;						
					}
					else
					{
						// End:0x19C
						if(__NFUN_130__(__NFUN_176__(userand, 0.5000000), ZPawn.HasLeftArm()))
						{
							GotoStateSave('SwipeLeft');
							bswiped = true;							
						}
						else
						{
							// End:0x1C1
							if(ZPawn.HasRightArm())
							{
								GotoStateSave('SwipeRight');
								bswiped = true;
							}
						}
					}
				}
				// End:0x32F
				if(__NFUN_129__(bswiped))
				{
					// End:0x235
					if(__NFUN_130__(__NFUN_130__(__NFUN_176__(Dist, __NFUN_171__(float(2), ZPawn.AttackRange.Min)), ZPawn.HasLeftArm()), ZPawn.HasRightArm()))
					{
						vomitf = __NFUN_171__(0.2500000, ZPawn.VomitFreq);						
					}
					else
					{
						vomitf = ZPawn.VomitFreq;
					}
					// End:0x263
					if(__NFUN_178__(__NFUN_195__(), vomitf))
					{
						GotoStateSave('VomitAttack');						
					}
					else
					{
						// End:0x29E
						if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
						{
							SetNextState('AttackTarget');
							GotoStateSave('TurretWait');							
						}
						else
						{
							SetNextState('AttackTarget');
							SetEndGoal(Attacker, 70.0000000);
							// End:0x301
							if(__NFUN_132__(__NFUN_132__(ZPawn.bIsDeathCrawling, ZPawn.bWantsToDeathCrawl), ZPawn.bMissingLegParts))
							{
								GotoStateSave('CrawlToAttacker');								
							}
							else
							{
								// End:0x324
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
				// End:0x36D
				if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
				{
					GotoStateSave('TurretWait');					
				}
				else
				{
					SetEndGoal(Attacker, 70.0000000);
					// End:0x3C5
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
		// End:0x40A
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
