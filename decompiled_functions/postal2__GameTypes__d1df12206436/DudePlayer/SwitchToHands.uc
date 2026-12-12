Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SwitchToHands'
exec function SwitchToHands()
{
	local bool bForce;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0xE5
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_119__(Pawn.Weapon.Class, MyPawn.HandsClass)), __NFUN_132__(__NFUN_129__(Pawn.PressingFire()), bForce)))
	{
		// End:0xAC
		if(__NFUN_130__(__NFUN_114__(LastWeaponSeen, Pawn.Weapon), __NFUN_129__(Pawn.Weapon.bCanThrow)))
		{
			LastWeaponSeen = none;
		}
		SwitchToThisWeapon(int(MyPawn.HandsClass.default.InventoryGroup), int(MyPawn.HandsClass.default.GroupOffset), true);
	}
	return;
}
