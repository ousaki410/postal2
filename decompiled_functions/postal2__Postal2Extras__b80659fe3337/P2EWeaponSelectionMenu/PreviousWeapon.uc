Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.PreviousWeapon'
simulated function PreviousWeapon()
{
	local float SlotRadianInterval;

	// End:0xC3
	if(__NFUN_130__(__NFUN_155__(int(SelectedSlot), -1), __NFUN_151__(WeaponSlots[int(SelectedSlot)].WeaponList.Length, 0)))
	{
		__NFUN_166__(WeaponSlots[int(SelectedSlot)].SelectedIndex);
		// End:0x81
		if(__NFUN_150__(WeaponSlots[int(SelectedSlot)].SelectedIndex, 0))
		{
			WeaponSlots[int(SelectedSlot)].SelectedIndex = __NFUN_147__(WeaponSlots[int(SelectedSlot)].WeaponList.Length, 1);
		}
		SlotRadianInterval = __NFUN_172__(3.1415927, float(SelectedSlotSize));
		WeaponSlots[int(SelectedSlot)].DesScrollRadian = __NFUN_171__(SlotRadianInterval, float(WeaponSlots[int(SelectedSlot)].SelectedIndex));
	}
	return;
}
