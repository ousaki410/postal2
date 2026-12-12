Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.RunToTarget.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0x2C
	if(__NFUN_254__(MyNextState, 'None'))
	{
		PrintStateError(" no mynextstate");
	}
	Pawn.SetWalking(false);
	// End:0x5D
	if(ZPawn.bFloating)
	{
		ZPawn.ChangeAnimation();
	}
	__NFUN_299__(Pawn.Rotation);
	// End:0x87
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
