Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.ShootAtAttackerDistance.HandleSurrender'
function HandleSurrender()
{
	local @NULL LookAtMe;

	// End:0x78
	if(MyPawn.bTeamLeader)
	{
		// End:0x78
		if(__NFUN_130__(__NFUN_119__(P2Weapon(LookAtMe.Weapon), none), __NFUN_151__(int(P2Weapon(LookAtMe.Weapon).ViolenceRank), 0)))
		{
			SetLastWeaponSeen(LookAtMe, Class<P2Weapon>(LookAtMe.Weapon.Class));
		}
	}
	// End:0x214
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Attacker), none), __NFUN_114__(Attacker, LookAtMe)), __NFUN_129__(Attacker.HasPantsDown())), __NFUN_132__(Attacker.ViolentWeaponNotEquipped(), __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker.Weapon, none), Attacker.Weapon.bMeleeWeapon), __NFUN_129__(TooCloseWithWeapon(Attacker, true))), __NFUN_129__(Attacker.Weapon.IsFiring())))))
	{
		// End:0x214
		if(__NFUN_132__(__NFUN_119__(Attacker.Weapon, none), __NFUN_130__(__NFUN_129__(Attacker.Weapon.IsFiring()), __NFUN_132__(__NFUN_154__(firecount, 0), __NFUN_129__(MyPawn.Weapon.bMeleeWeapon)))))
		{
			// End:0x1CC
			if(__NFUN_114__(MyPawn.LastDamageType, Class'BaseFX.KickingDamage'))
			{
				MyPawn.LastDamageType = none;
				GotoStateSave('ShootAtAttacker', 'FireNowPrep');
				StateChange = 1;
				return;				
			}
			else
			{
				// End:0x1F1
				if(MyPawn.bTeamLeader)
				{
					FollowLeadersState('WatchAttackerHighUp',,,,,,,, true);
				}
				GotoStateSave('WatchAttackerHighUp');
				Enemy = none;
				firecount = 0;
				StateChange = 1;
				return;
			}
		}
	}
	return;
}
