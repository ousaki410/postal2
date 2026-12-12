Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalController.InitFall.DecideNextState'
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
		if(MyPawn.TryToWaitForStasis())
		{
			GoIntoStasis();
		}
	}
	return;
}
