// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.MotherboardInstallPoint.InstallMotherboard

function InstallMotherboard()
{
	local @NULL EventInstigator;

	// End:0x26
	if(__NFUN_129__(bInstalled))
	{
		bInstalled = true;
		TriggerEvent(Event, self, EventInstigator);
		return true;
	}
	return false;
	return;
}

// obj decompile PLInventory.MotherboardInstallPoint.Touch

function Touch()
{
	local @NULL Other;

	// End:0xD9
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bInstalled), __NFUN_119__(Pawn(Other), none)), __NFUN_119__(P2Player(Pawn(Other).Controller), none)))
	{
		p2p = P2Player(Pawn(Other).Controller);
		p2p.SwitchToThisPowerup(int(Class'PLInventory.MotherboardInv'.default.InventoryGroup), int(Class'PLInventory.MotherboardInv'.default.GroupOffset));
		// End:0xD9
		if(__NFUN_119__(MotherboardInv(Pawn(Other).SelectedItem), none))
		{
			MotherboardInv(Pawn(Other).SelectedItem).RefreshHints();
			p2p.UpdateHudInvHints();
		}
	}
	return;
}

// obj decompile PLInventory.MotherboardInstallPoint.Trigger

event Trigger()
{
	local @NULL Other;

	bInstalled = true;
	return;
}
