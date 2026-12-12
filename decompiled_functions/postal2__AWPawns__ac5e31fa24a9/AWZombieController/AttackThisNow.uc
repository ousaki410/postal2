Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.AttackThisNow'
function AttackThisNow()
{
	local @NULL AttackMe;

	UpdateFloatTime();
	// End:0x1E7
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(AttackMe, none), __NFUN_119__(AttackMe, Hero)), __NFUN_114__(Attacker, none)), __NFUN_119__(AttackMe, Attacker)), __NFUN_119__(AttackMe, ZPawn)), AllowZombieAttack(AWZombie(AttackMe))), AllowCowBossAttack(AWCowBossPawn(AttackMe))), __NFUN_114__(AWHeadDogPawn(AttackMe), none)), bForce))
	{
		SaveNewAttacker(AttackMe);
		// End:0xD2
		if(__NFUN_130__(__NFUN_129__(ZPawn.bMissingLegParts), __NFUN_114__(OldAttacker, none)))
		{
			GotoStateSave('RecognizeAttacker');			
		}
		else
		{
			// End:0xE5
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('AttackTarget');
			// End:0x14B
			if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
			{
				// End:0x13D
				if(ZPawn.bMissingLegParts)
				{
					SetNextState('TurretWait');
					GotoStateSave('PrepToCrawl');					
				}
				else
				{
					GotoStateSave('TurretWait');
				}				
			}
			else
			{
				// End:0x1D4
				if(__NFUN_130__(ZPawn.bMissingLegParts, __NFUN_129__(ZPawn.bFloating)))
				{
					SetEndGoal(Attacker, 70.0000000);
					// End:0x1C6
					if(__NFUN_130__(__NFUN_129__(ZPawn.bIsDeathCrawling), __NFUN_129__(ZPawn.bWantsToDeathCrawl)))
					{
						SetNextState('CrawlToAttacker');
						GotoStateSave('PrepToCrawl');						
					}
					else
					{
						GotoStateSave('CrawlToAttacker');
					}					
				}
				else
				{
					GotoStateSave('WalkToAttacker');
				}
			}
		}
		StateChange = 1;
	}
	return;
}
