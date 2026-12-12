Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.RunToPounce.NextStateAfterHangUp'
function NextStateAfterHangUp()
{
	// End:0x33
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), float(400)))
	{
		__NFUN_165__(GiveUpCount);
	}
	// End:0x5A
	if(__NFUN_153__(GiveUpCount, 1))
	{
		SetAttacker(none);
		PlayerAttackedMe = none;
		GotoStateSave('Thinking');		
	}
	else
	{
		NextStateAfterGoal();
	}
	return;
}
