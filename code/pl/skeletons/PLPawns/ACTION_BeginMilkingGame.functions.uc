// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ACTION_BeginMilkingGame.InitActionFor

function InitActionFor()
{
	local @NULL C;

	// End:0xEB
	foreach C.__NFUN_313__(Class'PLPawns.BucketWeapon', bukkit)
	{
		P2AmmoInv(bukkit.AmmoType).bShowAmmoOnHud = true;
		P2AmmoInv(bukkit.AmmoType).bShowMaxAmmoOnHud = true;
		P2AmmoInv(bukkit.AmmoType).bShowAmmoAsPercent = true;
		bukkit.AmmoType.AmmoAmount = 0;
		bukkit.AmmoType.MaxAmmo = MilkRequired;
		bukkit.Event = CompletedEvent;
		bukkit.SecondaryMilkRequired = float(MilkRequiredSecondary);
		bukkit.SecondaryEvent = SecondaryEvent;		
	}	
	return false;
	return;
}
