Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.InvestigateWetness.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0xC5
	if(__NFUN_119__(AnimalPawn(LookAtMe), none))
	{
		// End:0xC3
		if(AnimalPawn(LookAtMe).bDangerous)
		{
			// End:0x80
			if(MyPawn.bHasViolentWeapon)
			{
				MyPawn.DropBoltons(MyPawn.Velocity);
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				SaveAttackerData(LookAtMe);
				GotoStateSave('RecognizeAttacker');				
			}
			else
			{
				GenSafeRangeMin();
				InterestPawn = LookAtMe;
				SetAttacker(InterestPawn);
				DangerPos = Attacker.Location;
				GotoStateSave('FleeFromAttacker');
			}
			StateChange = 1;
		}
		return;
	}
	// End:0xD5
	if(FriendWithMe(LookAtMe))
	{
		return;
	}
	// End:0xFD
	if(__NFUN_130__(MyPawn.bPlayerIsFriend, LookAtMe.bPlayer))
	{
		return;
	}
	p2weap = P2Weapon(LookAtMe.Weapon);
	// End:0x1AB
	if(__NFUN_119__(p2weap, none))
	{
		// End:0x159
		if(__NFUN_130__(LookAtMe.HasPantsDown(), LookAtMe.Weapon.IsFiring()))
		{
			GoKilling();			
		}
		else
		{
			// End:0x1AB
			if(__NFUN_130__(ConcernedAboutWeapon(p2weap), WeaponTurnedToUs(LookAtMe, MyPawn)))
			{
				// End:0x1AB
				if(__NFUN_119__(P2Player(Attacker.Controller), none))
				{
					GotoStateSave(GetAggressiveState());
					StateChange = 1;
					return;
				}
			}
		}
	}
	return;
	return;
}
