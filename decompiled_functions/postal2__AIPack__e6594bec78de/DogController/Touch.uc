Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = FPSPawn(Other);
	// End:0x1EC
	if(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)))
	{
		// End:0x1E9
		if(__NFUN_119__(ProspectiveHero, otherpawn))
		{
			// End:0x1BB
			if(__NFUN_179__(otherpawn.CollisionHeight, MyPawn.CollisionHeight))
			{
				ppawn = P2Pawn(otherpawn);
				// End:0xEA
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(ppawn, none), __NFUN_129__(ppawn.bHasViolentWeapon)), __NFUN_119__(PersonController(ppawn.Controller), none)), __NFUN_119__(PersonController(ppawn.Controller).Attacker, none)))
				{
					SetAttacker(ppawn);
					GotoStateSave('AttackTarget');					
				}
				else
				{
					// End:0x122
					if(__NFUN_130__(__NFUN_119__(ppawn, none), MyPawn.bGunCrazy))
					{
						SetAttacker(ppawn);
						GotoStateSave('AttackTarget');						
					}
					else
					{
						// End:0x14C
						if(__NFUN_130__(__NFUN_114__(Hero, otherpawn), __NFUN_151__(HeroLove, 0)))
						{
							BarkOrStare(otherpawn);							
						}
						else
						{
							// End:0x1B8
							if(__NFUN_114__(Hero, none))
							{
								// End:0x18A
								if(__NFUN_130__(__NFUN_114__(Attacker, otherpawn), __NFUN_151__(otherpawn.Health, 0)))
								{
									GotoStateSave('AttackTarget');									
								}
								else
								{
									// End:0x1B8
									if(__NFUN_130__(__NFUN_114__(PreviousActor, none), __NFUN_114__(Attacker, none)))
									{
										Focus = otherpawn;
										GotoStateSave('Growling');
									}
								}
							}
						}
					}
				}				
			}
			else
			{
				// End:0x1E9
				if(__NFUN_130__(__NFUN_114__(PreviousActor, none), __NFUN_114__(Attacker, none)))
				{
					SetAttacker(otherpawn);
					GotoStateSave('AttackTarget');
				}
			}
		}		
	}
	else
	{
		// End:0x29F
		if(__NFUN_119__(Mover(Other), none))
		{
			// End:0x266
			if(__NFUN_130__(__NFUN_119__(Hero, none), __NFUN_151__(HeroLove, 0)))
			{
				// End:0x263
				if(__NFUN_129__(__NFUN_281__('RunToHero')))
				{
					SetEndGoal(Hero, __NFUN_174__(70.0000000, __NFUN_171__(__NFUN_195__(), float(400))));
					// End:0x258
					if(__NFUN_254__(MyNextState, 'None'))
					{
						SetNextState('DisperseAroundHero');
					}
					GotoStateSave('RunToHero');
				}				
			}
			else
			{
				DangerPos = Other.Location;
				// End:0x294
				if(__NFUN_254__(MyNextState, 'None'))
				{
					SetNextState('Thinking');
				}
				GotoStateSave('RunAwayFromBumper');
			}
		}
	}
	return;
}
