Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.MoveAutonomous'
final function MoveAutonomous()
{
	local float DeltaTime;

	// End:0x14
	if(NewbRun)
	{
		bRun = 1;		
	}
	else
	{
		bRun = 0;
	}
	// End:0x30
	if(NewbDuck)
	{
		bDuck = 1;		
	}
	else
	{
		bDuck = 0;
	}
	bPressedJump = NewbPressedJump;
	HandleWalking();
	ProcessMove(DeltaTime, NewAccel, DoubleClickMove, DeltaRot);
	// End:0x84
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.__NFUN_3971__(DeltaTime);		
	}
	else
	{
		__NFUN_3971__(DeltaTime);
	}
	return;
}
