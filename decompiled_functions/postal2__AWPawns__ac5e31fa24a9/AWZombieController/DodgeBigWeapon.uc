Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.DodgeBigWeapon'
function DodgeBigWeapon()
{
	local @NULL Swinger;

	// End:0x2BE
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Hero, none), __NFUN_119__(Hero, Swinger)), __NFUN_129__(ZPawn.bFloating)))
	{
		SetAttacker(Swinger);
		// End:0x12A
		if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), ZPawn.PreSledgeChargeFreq), __NFUN_129__(bAttacking)))
		{
			// End:0x72
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetEndGoal(Attacker, 50.0000000);
			SetNextState('AttackTarget');
			// End:0xDB
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(ZPawn.bIsDeathCrawling), __NFUN_129__(ZPawn.bWantsToDeathCrawl)), __NFUN_129__(ZPawn.bMissingLegParts)))
			{
				GotoStateSave('RunToAttacker');				
			}
			else
			{
				GotoStateSave('CrawlToAttacker');
			}
			// End:0x11D
			if(__NFUN_129__(bIncreaseAttackSpeed))
			{
				bIncreaseAttackSpeed = true;
				ZPawn.GenAnimSpeed = __NFUN_171__(AttackSpeedMult, ZPawn.GenAnimSpeed);
			}
			StateChange = 1;
			return;			
		}
		else
		{
			// End:0x19B
			if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), ZPawn.PreSledgeAttackFreq), __NFUN_129__(bAttacking)))
			{
				// End:0x183
				if(__NFUN_129__(bIncreaseAttackSpeed))
				{
					bIncreaseAttackSpeed = true;
					ZPawn.GenAnimSpeed = __NFUN_171__(AttackSpeedMult, ZPawn.GenAnimSpeed);
				}
				GotoStateSave('AttackTarget');
				StateChange = 1;
				return;				
			}
			else
			{
				// End:0x2BE
				if(__NFUN_176__(__NFUN_195__(), ZPawn.PreSledgeFleeFreq))
				{
					usev = __NFUN_252__();
					usev.Z = 0.0000000;
					usev = __NFUN_215__(__NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), float(200)), float(200)), __NFUN_226__(usev)), ZPawn.Location);
					// End:0x208
					if(__NFUN_281__('LegMotionToTarget'))
					{
						bPreserveMotionValues = true;
					}
					SetEndPoint(usev, 70.0000000);
					SetNextState('AttackTarget');
					// End:0x271
					if(__NFUN_130__(__NFUN_130__(__NFUN_129__(ZPawn.bIsDeathCrawling), __NFUN_129__(ZPawn.bWantsToDeathCrawl)), __NFUN_129__(ZPawn.bMissingLegParts)))
					{
						GotoStateSave('RunToAttacker');						
					}
					else
					{
						GotoStateSave('CrawlToAttacker');
					}
					PrintDialogue("Yikes, a sledge!");
					Say(ZPawn.myDialog.lSeesEnemy, true,, true);
					StateChange = 1;
					return;
				}
			}
		}
	}
	return;
}
