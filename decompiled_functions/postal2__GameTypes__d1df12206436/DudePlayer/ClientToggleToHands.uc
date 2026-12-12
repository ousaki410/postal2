Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.ClientToggleToHands'
function ClientToggleToHands()
{
	local bool bForce;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x28F
	if(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_132__(__NFUN_129__(Pawn.PressingFire()), bForce)))
	{
		WeaponSelector.ResetIndexes();
		// End:0x1CA
		if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), __NFUN_155__(int(Pawn.Weapon.InventoryGroup), int(MyPawn.HandsClass.default.InventoryGroup))))
		{
			// End:0x12A
			if(__NFUN_119__(Pawn.Weapon, none))
			{
				// End:0x127
				if(__NFUN_155__(int(Pawn.Weapon.InventoryGroup), int(MyPawn.HandsClass.default.InventoryGroup)))
				{
					LastWeaponGroupHands = int(Pawn.Weapon.InventoryGroup);
					LastWeaponOffsetHands = int(Pawn.Weapon.GroupOffset);
				}				
			}
			else
			{
				LastWeaponGroupHands = int(MyPawn.HandsClass.default.InventoryGroup);
				LastWeaponOffsetHands = int(MyPawn.HandsClass.default.GroupOffset);
			}
			// End:0x1A6
			if(__NFUN_130__(__NFUN_114__(LastWeaponSeen, Pawn.Weapon), __NFUN_129__(Pawn.Weapon.bCanThrow)))
			{
				LastWeaponSeen = none;
			}
			SwitchToLastWeaponInGroup(int(MyPawn.HandsClass.default.InventoryGroup));
			return;			
		}
		else
		{
			// End:0x219
			if(__NFUN_154__(int(Pawn.Weapon.GroupOffset), int(Class'Inventory.UrethraWeapon'.default.GroupOffset)))
			{
				SwitchToLastWeaponInGroup(int(MyPawn.HandsClass.default.InventoryGroup));
				return;
			}
			// End:0x28F
			if(__NFUN_155__(LastWeaponGroupHands, int(MyPawn.HandsClass.default.InventoryGroup)))
			{
				// End:0x28F
				if(__NFUN_129__(SwitchToThisWeapon(LastWeaponGroupHands, LastWeaponOffsetHands)))
				{
					LastWeaponGroupHands = int(MyPawn.HandsClass.default.InventoryGroup);
					LastWeaponOffsetHands = int(MyPawn.HandsClass.default.GroupOffset);
				}
			}
		}
	}
	return;
}
