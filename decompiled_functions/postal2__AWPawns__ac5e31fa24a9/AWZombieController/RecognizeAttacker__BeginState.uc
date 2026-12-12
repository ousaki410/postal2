Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.RecognizeAttacker.BeginState'
function BeginState()
{
	PrintThisState();
	ZPawn.StopAcc();
	StateCount = 0;
	// End:0x3B
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	// End:0x87
	if(ZPawn.bHasHead)
	{
		PrintDialogue("Hey you!");
		Say(ZPawn.myDialog.lInvadesHome, true,, true);		
	}
	else
	{
		PrintDialogue("Gurgle.. Ouch!");
		// End:0xD4
		if(__NFUN_177__(Say(ZPawn.myDialog.lSpitting, true,, true), float(0)))
		{
			ZPawn.DoNeckGurgle();
		}
	}
	return;
}
