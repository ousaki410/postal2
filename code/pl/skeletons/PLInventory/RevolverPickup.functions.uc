// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.RevolverPickup.InitDroppedPickupFor

function InitDroppedPickupFor()
{
	local @NULL Inv;

	super(P2WeaponPickup).InitDroppedPickupFor(Inv);
	// End:0x36
	if(__NFUN_119__(RevolverWeapon(Inv), none))
	{
		SaveExecutionLevel = byte(RevolverWeapon(Inv).ExecutionLevel);
	}
	return;
}

// obj decompile PLInventory.RevolverPickup.SpawnCopy

function SpawnCopy()
{
	local @NULL Other;

	Copy = super(P2WeaponPickup).SpawnCopy(Other);
	// End:0x49
	if(__NFUN_130__(__NFUN_119__(RevolverWeapon(Copy), none), __NFUN_119__(Owner, none)))
	{
		RevolverWeapon(Copy).ExecutionLevel = int(SaveExecutionLevel);
	}
	return Copy;
	return;
}
