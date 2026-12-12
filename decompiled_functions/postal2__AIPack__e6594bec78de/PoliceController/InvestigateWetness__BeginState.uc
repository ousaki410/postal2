Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.InvestigateWetness.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x20
	if(InterestPawn.bPlayer)
	{
		bImportantDialog = true;
	}
	// End:0x5B
	if(__NFUN_114__(Attacker, InterestPawn))
	{
		SayTime = Say(MyPawn.myDialog.lAfterGettingPissedOn, bImportantDialog);		
	}
	else
	{
		// End:0xBE
		if(CanSeePawn(MyPawn, InterestPawn))
		{
			DetermineLeader();
			PrintDialogue("Hey, what are you doing!!");
			MyPawn.DisgustedSpitting(MyPawn.myDialog.lGettingPissedOn);			
		}
		else
		{
			SayTime = Say(MyPawn.myDialog.lWhatThe, bImportantDialog);
		}
	}
	return;
}
