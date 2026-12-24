// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PLSwordWeapon.PickFireAnim

function PickFireAnim()
{
	local name ReturnValue;

	// End:0x13
	if(__NFUN_154__(__NFUN_167__(2), 0))
	{
		return 'Shoot1a';		
	}
	else
	{
		return 'Shoot1b';
	}
	return;
}

// obj decompile PLInventory.PLSwordWeapon.PlayIdleAnim

simulated function PlayIdleAnim()
{
	// End:0x42
	if(__NFUN_176__(__NFUN_195__(), 0.2500000))
	{
		// End:0x2D
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			__NFUN_259__('Idle_Taunt1', WeaponSpeedIdle, 0.0000000);			
		}
		else
		{
			__NFUN_259__('Idle_Taunt2', WeaponSpeedIdle, 0.0000000);
		}		
	}
	else
	{
		__NFUN_259__('Idle', WeaponSpeedIdle, 0.0000000);
	}
	return;
}
