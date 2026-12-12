Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.AttackBase.BeginState'
function BeginState()
{
	PrintThisState();
	ZPawn.StopAcc();
	StateCount = 0;
	// End:0x3B
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	// End:0x85
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Attacker, none), Attacker.bDeleteMe), __NFUN_152__(Attacker.Health, 0)))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0x139
		if(__NFUN_129__(ZPawn.__NFUN_548__(Attacker.Location, ZPawn.Location)))
		{
			SetNextState('AttackTarget');
			SetEndGoal(Attacker, 70.0000000);
			// End:0x12B
			if(__NFUN_130__(__NFUN_129__(ZPawn.bFloating), __NFUN_132__(__NFUN_132__(ZPawn.bIsDeathCrawling, ZPawn.bWantsToDeathCrawl), ZPawn.bMissingLegParts)))
			{
				GotoStateSave('CrawlToAttacker');				
			}
			else
			{
				GotoStateSave('WalkToAttacker');
			}			
		}
		else
		{
			// End:0x180
			if(ZPawn.bHasHead)
			{
				PrintDialogue("Attack yell");
				Say(ZPawn.myDialog.lWhileFighting, true, true);				
			}
			else
			{
				PrintDialogue("Gurgle.. attack!");
				// End:0x1CE
				if(__NFUN_177__(Say(ZPawn.myDialog.lSpitting, true, true), float(0)))
				{
					ZPawn.DoNeckGurgle();
				}
			}
		}
	}
	return;
}
