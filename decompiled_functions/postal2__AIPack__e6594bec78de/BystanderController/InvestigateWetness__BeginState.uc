Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.InvestigateWetness.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x43
	if(__NFUN_114__(Attacker, InterestPawn))
	{
		PrintDialogue("Gross!");
		Say(MyPawn.myDialog.lAfterGettingPissedOn);		
	}
	else
	{
		// End:0x9A
		if(CanSeePawn(MyPawn, InterestPawn))
		{
			SetAttacker(InterestPawn);
			MyPawn.DisgustedSpitting(MyPawn.myDialog.lGettingPissedOn);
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
