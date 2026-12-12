Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.ReactToGasoline.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x2B
	if(__NFUN_130__(__NFUN_114__(Attacker, InterestPawn), __NFUN_119__(InterestPawn, none)))
	{
		DecideNextState();		
	}
	else
	{
		// End:0x93
		if(CanSeePawn(MyPawn, InterestPawn))
		{
			SetAttacker(InterestPawn);
			PrintDialogue("What the...?");
			SayTime = Say(MyPawn.myDialog.lWhatThe);
			CanSeePawn(MyPawn, InterestPawn);			
		}
		else
		{
			PrintDialogue("What the...?");
			SayTime = Say(MyPawn.myDialog.lWhatThe);
		}
	}
	MyPawn.ShouldCrouch(false);
	return;
}
