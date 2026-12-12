Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.CrabShuffleFromAttacker.BeginState'
function BeginState()
{
	// End:0x26
	if(__NFUN_254__(MyNextState, 'None'))
	{
		PrintStateError(" no mynextstate");
	}
	__NFUN_299__(MyPawn.Rotation);
	// End:0x50
	if(__NFUN_119__(EndGoal, none))
	{
		SetActorTarget(EndGoal);		
	}
	else
	{
		SetActorTargetPoint(endpoint);
	}
	return;
}
