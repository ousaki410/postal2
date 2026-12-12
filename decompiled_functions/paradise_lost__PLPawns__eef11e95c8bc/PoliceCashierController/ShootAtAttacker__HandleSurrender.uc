Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PoliceCashierController.ShootAtAttacker.HandleSurrender'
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
