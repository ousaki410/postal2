Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.ReactToGasoline.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x57
	if(__NFUN_114__(Attacker, InterestPawn))
	{
		PrintDialogue("Oh, that's it.");
		SayTime = Say(MyPawn.myDialog.lCop_SomeoneDisobeyed, bImportantDialog);		
	}
	else
	{
		// End:0xBA
		if(CanSeePawn(MyPawn, InterestPawn))
		{
			DetermineLeader();
			PrintDialogue("Hey, what are you doing!!");
			MyPawn.DisgustedSpitting(MyPawn.myDialog.lGettingPissedOn);			
		}
		else
		{
			PrintDialogue("What the...?");
		}
	}
	SayTime = Say(MyPawn.myDialog.lWhatThe, bImportantDialog);
	return;
}
