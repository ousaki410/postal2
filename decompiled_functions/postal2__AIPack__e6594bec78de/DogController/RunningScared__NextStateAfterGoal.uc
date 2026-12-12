Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.RunningScared.NextStateAfterGoal'
function NextStateAfterGoal()
{
	FPSPawn(Pawn).StopAcc();
	// End:0x54
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_119__(Attacker, Hero)), __NFUN_151__(Attacker.Health, 0)))
	{
		GotoStateSave('AttackTarget');		
	}
	else
	{
		__NFUN_113__(MyNextState, MyNextLabel);
	}
	return;
}
