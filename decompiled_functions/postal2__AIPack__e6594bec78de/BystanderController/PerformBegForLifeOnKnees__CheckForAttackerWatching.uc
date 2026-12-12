Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.PerformBegForLifeOnKnees.CheckForAttackerWatching'
function CheckForAttackerWatching()
{
	local @NULL Dir;

	// End:0x1E1
	if(__NFUN_177__(UseAttribute, float(0)))
	{
		// End:0x1E1
		if(__NFUN_132__(__NFUN_132__(__NFUN_129__(CanSeePawn(Attacker, MyPawn)), __NFUN_152__(int(P2Weapon(Attacker.Weapon).ViolenceRank), 0)), __NFUN_177__(__NFUN_225__(__NFUN_216__(MyPawn.Location, Attacker.Location)), __NFUN_171__(float(2), Attacker.Weapon.TraceDist))))
		{
			// End:0x157
			if(__NFUN_177__(float(MyPawn.Health), __NFUN_171__(0.4000000, MyPawn.HealthMax)))
			{
				// End:0x13B
				if(__NFUN_130__(__NFUN_180__(UseAttribute, float(2)), __NFUN_178__(__NFUN_195__(), MyPawn.Cajones)))
				{
					PrintDialogue("eheheeheeee...I'm getting away!");
					Say(MyPawn.myDialog.lSnickering);
					DangerPos = Attacker.Location;
					GoFindACop();
					return;
				}
				// End:0x154
				if(__NFUN_180__(UseAttribute, float(3)))
				{
					// End:0x154
					if(TryGoForGun())
					{
						return;
					}
				}				
			}
			else
			{
				// End:0x16C
				if(__NFUN_180__(UseAttribute, float(1)))
				{
					DoDeathCrawlAway();
					return;
				}
			}
			// End:0x1AE
			if(__NFUN_130__(__NFUN_180__(UseAttribute, float(4)), __NFUN_178__(__NFUN_195__(), MyPawn.Rebel)))
			{
				SetNextState('PerformBegForLifeOnKnees', 'Rebeg');
				GotoStateSave('VerballyAbuseAttackerAfterBeg');
				return;
			}
			// End:0x1E1
			if(__NFUN_177__(float(StateCount), __NFUN_171__(__NFUN_195__(), float(10))))
			{
				DangerPos = Attacker.Location;
				GotoStateSave('FleeFromDanger');
			}
		}
	}
	return;
}
