Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WalkToSuspect.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	__NFUN_299__(MyPawn.Rotation);
	// End:0xC6
	if(__NFUN_130__(__NFUN_114__(LookAtMe, Attacker), CanSeePawn(MyPawn, LookAtMe)))
	{
		CheckForAttackerMoved(StateChange);
		// End:0x4F
		if(__NFUN_154__(int(StateChange), 1))
		{
			return;
		}
		p2weap = P2Weapon(LookAtMe.Weapon);
		// End:0xC6
		if(__NFUN_119__(p2weap, none))
		{
			// End:0xC6
			if(WeaponTurnedToUs(LookAtMe, MyPawn))
			{
				// End:0xC6
				if(__NFUN_132__(__NFUN_151__(int(p2weap.ViolenceRank), 0), LookAtMe.HasPantsDown()))
				{
					// End:0xC6
					if(__NFUN_129__(CheckToGoKilling()))
					{
						GotoStateSave('TellHimToDropWeapon');
					}
				}
			}
		}
	}
	return;
}
