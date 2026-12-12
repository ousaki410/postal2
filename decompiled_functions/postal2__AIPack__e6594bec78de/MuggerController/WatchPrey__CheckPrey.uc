Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.WatchPrey.CheckPrey'
function CheckPrey()
{
	local float usedist;

	// End:0x17
	if(PreyIsInvalid())
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0x44
		if(__NFUN_130__(__NFUN_177__(TimeWatchingPrey, 4.0000000), __NFUN_177__(__NFUN_195__(), __NFUN_172__(TimeWatchingPrey, 60.0000000))))
		{
			PrepToMug();			
		}
		else
		{
			// End:0xC4
			if(__NFUN_129__(__NFUN_548__(InterestPawn.Location, MyPawn.Location)))
			{
				SetEndGoal(InterestPawn, CurrentFloat);
				CurrentFloat = __NFUN_171__(0.9500000, CurrentFloat);
				// End:0xA3
				if(__NFUN_176__(CurrentFloat, float(70)))
				{
					CurrentFloat = 70.0000000;
				}
				SetNextState('WatchPrey');
				ScreamState = 0;
				GotoStateSave('RunToTarget');				
			}
			else
			{
				usedist = __NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location));
				// End:0x145
				if(__NFUN_177__(usedist, float(1800)))
				{
					SetEndPoint(InterestPawn.Location, __NFUN_175__(1800.0000000, MyPawn.CollisionRadius));
					SetNextState('WatchPrey');
					ScreamState = 0;
					GotoStateSave('RunToTarget');					
				}
				else
				{
					// End:0x195
					if(__NFUN_177__(usedist, float(500)))
					{
						SetEndPoint(InterestPawn.Location, __NFUN_175__(500.0000000, MyPawn.CollisionRadius));
						SetNextState('WatchPrey');
						GotoStateSave('WalkToPrey');
					}
				}
			}
		}
	}
	return;
}
