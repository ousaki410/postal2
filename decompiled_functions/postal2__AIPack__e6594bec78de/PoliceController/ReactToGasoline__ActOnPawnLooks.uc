Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.ReactToGasoline.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x10
	if(FriendWithMe(LookAtMe))
	{
		return;
	}
	// End:0x38
	if(__NFUN_130__(MyPawn.bPlayerIsFriend, LookAtMe.bPlayer))
	{
		return;
	}
	p2weap = P2Weapon(LookAtMe.Weapon);
	// End:0xAE
	if(__NFUN_119__(p2weap, none))
	{
		// End:0xAE
		if(__NFUN_130__(ConcernedAboutWeapon(p2weap), WeaponTurnedToUs(LookAtMe, MyPawn)))
		{
			// End:0xAE
			if(__NFUN_119__(P2Player(Attacker.Controller), none))
			{
				GotoStateSave(GetAggressiveState());
				StateChange = 1;
				return;
			}
		}
	}
	return;
	return;
}
