// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.MountedWeaponTrigger.Touch

function Touch()
	{
		local @NULL Other;

		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponTrigger.UsedBy

function UsedBy()
	{
		local @NULL User;

		// End:0x1F
		if(__NFUN_119__(MountedWeapon, none))
		{
			MountedWeapon.NotifyUse(User);
		}
		return;
	}
