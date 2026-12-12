Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.GaryController.ShootAtAttacker.FightTalk'
function FightTalk()
{
	// End:0x81
	if(__NFUN_178__(__NFUN_195__(), MyPawn.TalkWhileFighting))
	{
		// End:0x55
		if(Attacker.__NFUN_303__('Police'))
		{
			SayTime = Say(MyPawn.myDialog.lGary_ToCops, bImportantDialog);			
		}
		else
		{
			SayTime = Say(MyPawn.myDialog.lWhileFighting, bImportantDialog);
		}		
	}
	else
	{
		SayTime = 0.0000000;
	}
	return;
}
