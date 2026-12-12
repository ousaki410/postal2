Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SwitchToLastWeapon'
exec function SwitchToLastWeapon()
{
	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("Switch to last weapon", string(LastWeaponGroup)), string(LastWeaponOffset)), "Current"), string(Pawn.Weapon)), "Pending"), string(Pawn.PendingWeapon)));
	// End:0xC5
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn.PendingWeapon, none), __NFUN_154__(int(Pawn.PendingWeapon.InventoryGroup), LastWeaponGroup)), __NFUN_154__(int(Pawn.PendingWeapon.GroupOffset), LastWeaponOffset)))
	{
		return;
	}
	SwitchToThisWeapon(LastWeaponGroup, LastWeaponOffset);
	RegisterLastWeapon();
	return;
}
