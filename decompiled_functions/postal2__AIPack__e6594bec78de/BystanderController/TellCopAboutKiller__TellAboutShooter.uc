Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.TellCopAboutKiller.TellAboutShooter'
function TellAboutShooter()
{
	// End:0xE6
	if(__NFUN_119__(InterestPawn2, none))
	{
		PrintDialogue("There's a guy shooting people over there! Go check!");
		SayTime = Say(MyPawn.myDialog.lKillingOverThere);
		// End:0xAD
		if(__NFUN_129__(DudeDressedAsCop(InterestPawn2)))
		{
			PoliceController(InterestPawn2.Controller).HearAboutKiller(DangerPos, Attacker, MyPawn, SayTime);			
		}
		else
		{
			__NFUN_231__("I TOLD THE POSTAL DUDE SOMETHING AS HE WAS A COP!!");
		}		
	}
	else
	{
		PrintStateError("No interest pawn2!");
	}
	return;
}
