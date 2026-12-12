Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.InitFall.DecideNextState'
function DecideNextState()
{
	ForceInitPawnAttributes();
	FPSPawn(Pawn).PrepInitialState();
	// End:0x4A
	if(FPSPawn(Pawn).bCanEnterHomes)
	{
		FindHomeList(FPSPawn(Pawn).HomeTag);
	}
	FindPathList();
	// End:0x79
	if(__NFUN_130__(__NFUN_255__(MyNextState, 'None'), __NFUN_255__(MyNextState, 'None')))
	{
		GotoNextState();		
	}
	else
	{
		GotoStateSave('Thinking');
		// End:0x9C
		if(ZPawn.TryToWaitForStasis())
		{
			GoIntoStasis();
		}
	}
	return;
}
