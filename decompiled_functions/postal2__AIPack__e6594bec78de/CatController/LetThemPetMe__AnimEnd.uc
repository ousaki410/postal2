Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.LetThemPetMe.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x9B
	if(__NFUN_154__(Channel, 0))
	{
		// End:0x37
		if(__NFUN_154__(StateCount, 0))
		{
			__NFUN_113__(__NFUN_284__(), 'LoopLaying');			
		}
		else
		{
			// End:0x68
			if(__NFUN_154__(StateCount, 1))
			{
				// End:0x5B
				if(__NFUN_178__(__NFUN_195__(), 0.3500000))
				{
					__NFUN_113__(__NFUN_284__(), 'LoopLaying');					
				}
				else
				{
					__NFUN_113__(__NFUN_284__(), 'GetBackUp');
				}				
			}
			else
			{
				MyPawn.ChangeAnimation();
				SetEndGoal(__NFUN_525__(), 70.0000000);
				SetNextState('Thinking');
				GotoStateSave('WalkToTarget');
			}
		}
	}
	return;
}
