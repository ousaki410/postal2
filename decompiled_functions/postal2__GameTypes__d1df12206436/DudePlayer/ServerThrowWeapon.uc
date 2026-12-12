Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.ServerThrowWeapon'
function ServerThrowWeapon()
{
	local @NULL Inv;

	// End:0x163
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bShowWeaponHints, P2Weapon(Pawn.Weapon).bArrestableWeapon), __NFUN_119__(LastWeaponSeen, none)), __NFUN_129__(LastWeaponSeen.default.bArrestableWeapon)))
	{
		Inv = Pawn.Inventory;
		J0x62:

		// End:0xF5 [Loop If]
		if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(bFoundIt)))
		{
			// End:0xDE
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_154__(int(Inv.InventoryGroup), int(LastWeaponSeen.default.InventoryGroup))), __NFUN_154__(int(Inv.GroupOffset), int(LastWeaponSeen.default.GroupOffset))))
			{
				bFoundIt = true;				
			}
			else
			{
				Inv = Inv.Inventory;
			}
			// [Loop Continue]
			goto J0x62;
		}
		// End:0x160
		if(bFoundIt)
		{
			// End:0x160
			if(MyPawn.TossThisInventory(GenTossVel(), Inv))
			{
				LastWeaponSeen = none;
				LastWeaponGroupHands = int(MyPawn.Weapon.InventoryGroup);
				LastWeaponOffsetHands = int(MyPawn.Weapon.GroupOffset);
			}
		}		
	}
	else
	{
		// End:0x182
		if(__NFUN_129__(Pawn.Weapon.bCanThrow))
		{
			return;
		}
		Pawn.TossWeapon(GenTossVel());
		// End:0x1E0
		if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), __NFUN_114__(Pawn.Weapon.Instigator, none)))
		{
			// End:0x1DA
			if(bShowWeaponHints)
			{
				LastWeaponSeen = none;
			}
			ToggleToHands();
		}
	}
	return;
}
