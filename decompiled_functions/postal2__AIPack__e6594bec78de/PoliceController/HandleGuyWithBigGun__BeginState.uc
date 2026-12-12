Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.HandleGuyWithBigGun.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0xC9
	if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_119__(Enemy, Attacker)))
	{
		// End:0xC6
		if(MyPawn.bTeamLeader)
		{
			// End:0xC6
			if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), float(400)))
			{
				UseAttribute = MyPawn.Reactivity;
				PrintDialogue("Well, well, what do we have here?");
				SayTime = Say(MyPawn.myDialog.lCop_NoticeIllegalThing, bImportantDialog);
			}
		}		
	}
	else
	{
		GotoStateSave('ShootAtAttacker');
		return;
	}
	return;
}
