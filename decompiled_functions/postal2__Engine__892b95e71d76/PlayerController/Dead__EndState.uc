Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.Dead.EndState'
function EndState()
{
	CleanOutSavedMoves();
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	// End:0x48
	if(__NFUN_129__(PlayerReplicationInfo.bOutOfLives))
	{
		bBehindView = false;
	}
	bPressedJump = false;
	myHUD.bShowScores = false;
	return;
}
