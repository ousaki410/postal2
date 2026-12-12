Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Roaming.ShareWith'
function ShareWith()
{
	local @NULL Other;

	// End:0x87
	if(MoveTarget.__NFUN_303__('WeaponPickup'))
	{
		// End:0x50
		if(__NFUN_132__(__NFUN_176__(Pawn.Weapon.AIRating, 0.5000000), WeaponPickup(MoveTarget).bWeaponStay))
		{
			return;
		}
		bIsWeapon = true;
		bHaveItem = __NFUN_119__(Pawn.FindInventoryType(Pickup(MoveTarget).InventoryType), none);		
	}
	else
	{
		// End:0xBA
		if(MoveTarget.__NFUN_303__('TournamentHealth'))
		{
			bIsHealth = true;
			// End:0xBA
			if(__NFUN_150__(Pawn.Health, 80))
			{
				return;
			}
		}
	}
	// End:0x12A
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_152__(Other.Health, 0), Other.PlayerReplicationInfo.bIsSpectator), __NFUN_177__(__NFUN_225__(__NFUN_216__(Other.Location, Pawn.Location)), float(1250))), __NFUN_129__(__NFUN_514__(Other))))
	{
		return;
	}
	// End:0x164
	if(bIsHealth)
	{
		// End:0x161
		if(__NFUN_151__(Pawn.Health, __NFUN_146__(Other.Health, 10)))
		{
			__NFUN_113__('RestFormation');
			return;
		}		
	}
	else
	{
		// End:0x1B2
		if(__NFUN_130__(__NFUN_130__(bIsWeapon, __NFUN_119__(Other.Weapon, none)), __NFUN_176__(Other.Weapon.AIRating, 0.5000000)))
		{
			__NFUN_113__('RestFormation');
			return;			
		}
		else
		{
			bOtherHas = __NFUN_119__(Other.FindInventoryType(Pickup(MoveTarget).InventoryType), none);
			// End:0x1FD
			if(__NFUN_130__(bHaveItem, __NFUN_129__(bOtherHas)))
			{
				__NFUN_113__('RestFormation');
				return;
			}
		}
	}
	return;
}
