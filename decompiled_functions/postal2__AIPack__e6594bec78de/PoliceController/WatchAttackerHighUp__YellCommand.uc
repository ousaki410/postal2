Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchAttackerHighUp.YellCommand'
function YellCommand()
{
	local @NULL bcont;

	OrderYelled(Class'MoreGame.AuthorityOrderMarker');
	PrintDialogue(__NFUN_112__(string(self), " drop it! "));
	bcont = BystanderController(Attacker.Controller);
	// End:0x5A
	if(__NFUN_119__(bcont, none))
	{
		bcont.CopTriesToArrestMe(MyPawn);
	}
	// End:0xB7
	if(__NFUN_129__(Attacker.HasPantsDown()))
	{
		PrintDialogue("Put your weapon down!");
		SayTime = Say(MyPawn.myDialog.lCop_PutDownWeapon1, bImportantDialog);		
	}
	else
	{
		PrintDialogue("Pull your pants up!");
		SayTime = Say(MyPawn.myDialog.lCop_PutAwayDick1, bImportantDialog);
	}
	return;
}
