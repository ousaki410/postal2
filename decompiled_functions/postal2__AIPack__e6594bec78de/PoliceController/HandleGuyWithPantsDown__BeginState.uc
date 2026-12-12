Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.HandleGuyWithPantsDown.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0xA3
	if(MyPawn.bTeamLeader)
	{
		// End:0x9B
		if(__NFUN_130__(__NFUN_119__(Enemy, InterestPawn), __NFUN_119__(Attacker, InterestPawn)))
		{
			UseAttribute = MyPawn.Reactivity;
			PrintDialogue("Okay.. this oughta be good.");
			SayTime = Say(MyPawn.myDialog.lNoticeDickOut, bImportantDialog);			
		}
		else
		{
			GoKilling();
			return;
		}
	}
	return;
}
