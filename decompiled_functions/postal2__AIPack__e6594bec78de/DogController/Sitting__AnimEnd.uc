Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.Sitting.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x99
	if(__NFUN_154__(Channel, 0))
	{
		GoToHero(true, StateChange);
		// End:0x99
		if(__NFUN_154__(int(StateChange), 0))
		{
			// End:0x50
			if(__NFUN_154__(StateCount, 0))
			{
				__NFUN_113__(__NFUN_284__(), 'LoopSitting');				
			}
			else
			{
				// End:0x8E
				if(__NFUN_154__(StateCount, 1))
				{
					// End:0x81
					if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.1500000), __NFUN_114__(Hero, none)))
					{
						__NFUN_113__(__NFUN_284__(), 'LoopSitting');						
					}
					else
					{
						__NFUN_113__(__NFUN_284__(), 'StandBackUp');
					}					
				}
				else
				{
					GotoStateSave('Thinking');
				}
			}
		}
	}
	return;
}
