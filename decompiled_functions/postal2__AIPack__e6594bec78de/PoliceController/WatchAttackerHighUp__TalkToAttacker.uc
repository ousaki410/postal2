Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchAttackerHighUp.TalkToAttacker'
function TalkToAttacker()
{
	local float ReturnValue;

	SayTime = 0.0000000;
	// End:0x10E
	if(__NFUN_130__(MyPawn.bTeamLeader, __NFUN_176__(__NFUN_195__(), 0.2000000)))
	{
		// End:0x4A
		if(LeaderSensesWeapon())
		{
			PlayerHintDropWeapon(Attacker, true, true);
			YellCommand();			
		}
		else
		{
			// End:0xCD
			if(__NFUN_130__(__NFUN_154__(__NFUN_167__(2), 0), __NFUN_177__(Attacker.Location.Z, __NFUN_174__(MyPawn.Location.Z, MyPawn.CollisionHeight))))
			{
				PrintDialogue("Get down here!");
				SayTime = Say(MyPawn.myDialog.lGetDown);				
			}
			else
			{
				PrintDialogue("You're not so tough...");
				SayTime = Say(MyPawn.myDialog.lTrashTalk);
			}
		}
	}
	return SayTime;
	return;
}
