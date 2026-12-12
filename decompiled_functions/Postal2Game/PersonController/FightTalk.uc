Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.FightTalk'
function FightTalk()
{
	// End:0x5F
	if(__NFUN_178__(__NFUN_195__(), MyPawn.TalkWhileFighting))
	{
		Say(MyPawn.myDialog.lWhileFighting, bImportantDialog);
		SayTime = 0.0000000;
		PrintDialogue("Fight like a man!");		
	}
	else
	{
		SayTime = 0.0000000;
	}
	return;
}
