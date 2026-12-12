Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.Thinking.PickNextDest'
function PickNextDest()
{
	// End:0x77
	if(__NFUN_132__(__NFUN_132__(MyPawn.bTeamLeader, __NFUN_114__(MyPawn.MyLeader, none)), __NFUN_114__(MyPawn.MyLeader.Controller, none)))
	{
		// End:0x69
		if(PickRandomDest())
		{
			SetNextState('Thinking');
			GotoStateSave('WalkToTarget');			
		}
		else
		{
			GotoStateSave('Thinking');
		}		
	}
	else
	{
		SetNextState('Thinking');
		GotoStateSave('WalkToLeader');
	}
	return;
}
