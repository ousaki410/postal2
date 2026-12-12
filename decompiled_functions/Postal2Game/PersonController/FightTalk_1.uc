Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttackerDistance.FightTalk'
function FightTalk()
{
	local float temptime;

	// End:0xA7
	if(__NFUN_178__(__NFUN_195__(), MyPawn.TalkWhileFighting))
	{
		temptime = Say(MyPawn.myDialog.lWhileFighting, bImportantDialog);
		// End:0x8B
		if(__NFUN_130__(__NFUN_119__(MyPawn.Weapon, none), MyPawn.Weapon.bMeleeWeapon))
		{
			SayTime = __NFUN_171__(__NFUN_174__(__NFUN_171__(3.0000000, __NFUN_195__()), float(2)), temptime);
		}
		PrintDialogue("Fight like a man!");		
	}
	else
	{
		SayTime = 0.0000000;
	}
	return;
}
