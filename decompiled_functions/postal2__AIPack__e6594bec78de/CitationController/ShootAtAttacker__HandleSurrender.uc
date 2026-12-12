Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CitationController.ShootAtAttacker.HandleSurrender'
function HandleSurrender()
{
	local @NULL LookAtMe;

	// End:0x11A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Attacker), none), __NFUN_114__(Attacker, LookAtMe)), __NFUN_132__(Attacker.ViolentWeaponNotEquipped(), __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker.Weapon, none), Attacker.Weapon.bMeleeWeapon), __NFUN_129__(TooCloseWithWeapon(Attacker, true))), __NFUN_129__(Attacker.Weapon.IsFiring())))))
	{
		// End:0x11A
		if(__NFUN_132__(__NFUN_129__(Attacker.HasPantsDown()), __NFUN_130__(__NFUN_129__(Attacker.Weapon.IsFiring()), __NFUN_132__(__NFUN_154__(firecount, 0), __NFUN_129__(MyPawn.Weapon.bMeleeWeapon)))))
		{
			Enemy = none;
			firecount = 0;
			StateChange = 1;
			GotoStateSave('WatchThreateningPawn');
		}
	}
	return;
}
