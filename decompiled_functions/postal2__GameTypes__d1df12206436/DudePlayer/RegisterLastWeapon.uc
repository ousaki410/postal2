Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.RegisterLastWeapon'
function RegisterLastWeapon()
{
	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__("Register last weapon current", string(Pawn.Weapon)), "pending"), string(Pawn.PendingWeapon)));
	// End:0x11A
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_132__(__NFUN_155__(LastWeaponGroup, int(Pawn.Weapon.InventoryGroup)), __NFUN_155__(LastWeaponOffset, int(Pawn.Weapon.GroupOffset)))))
	{
		LastWeaponGroup = int(Pawn.Weapon.InventoryGroup);
		LastWeaponOffset = int(Pawn.Weapon.GroupOffset);
		__NFUN_231__(__NFUN_168__(__NFUN_168__("Last weapon registered as", string(LastWeaponGroup)), string(LastWeaponOffset)));
	}
	return;
}
