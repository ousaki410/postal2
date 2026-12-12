Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RecognizeNearbyShooter.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	SwitchToBestWeapon();
	DetermineLeader();
	// End:0x74
	if(FriendWithMe(Attacker))
	{
		SetAttacker(PersonController(Attacker.Controller).Attacker, true);
		LastAttackerPos = PersonController(Attacker.Controller).LastAttackerPos;
	}
	// End:0x1AC
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_119__(Enemy, Attacker)), __NFUN_114__(AnimalPawn(Attacker), none)))
	{
		UseAttribute = MyPawn.Reactivity;
		// End:0xF0
		if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_533__(Attacker)))
		{
			UsePatience = MyPawn.Patience;
			GotoStateSave(GetAggressiveState());
			return;
		}
		CurrentFloat = __NFUN_225__(__NFUN_216__(LastAttackerPos, MyPawn.Location));
		CurrentDist = __NFUN_172__(CurrentFloat, float(2048));
		CurrentFloat = 2048.0000000;
		// End:0x1A2
		if(__NFUN_119__(Attacker, none))
		{
			// End:0x197
			if(MyPawn.bTeamLeader)
			{
				PrintDialogue("We've got a problem! I need backup!");
				SayTime = Say(MyPawn.myDialog.lCop_CallForBackup);
			}
			AskWhereAttackerIs(LastAttackerPos);
		}
		StateCount = 0;		
	}
	else
	{
		GotoStateSave('ShootAtAttacker');
		return;
	}
	return;
}
