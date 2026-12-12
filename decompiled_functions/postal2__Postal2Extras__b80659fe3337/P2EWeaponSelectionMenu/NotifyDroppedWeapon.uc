Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.NotifyDroppedWeapon'
simulated function NotifyDroppedWeapon()
{
	local @NULL DroppedWeapon;

	Group = __NFUN_249__(__NFUN_147__(int(DroppedWeapon.InventoryGroup), 1), 4);
	i = 0;
	J0x24:

	// End:0xCB [Loop If]
	if(__NFUN_150__(i, WeaponSlots[Group].WeaponList.Length))
	{
		// End:0xC1
		if(__NFUN_114__(WeaponSlots[Group].WeaponList[i], DroppedWeapon))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__("P2EWeaponMenu: Removing ", string(WeaponSlots[Group].WeaponList[i])), " from weapon list"));
			WeaponSlots[Group].WeaponList.Remove(i, 1);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x24;
	}
	// End:0x116
	if(__NFUN_153__(WeaponSlots[Group].SelectedIndex, WeaponSlots[Group].WeaponList.Length))
	{
		WeaponSlots[Group].SelectedIndex = __NFUN_147__(WeaponSlots[Group].WeaponList.Length, 1);
	}
	__NFUN_231__(__NFUN_112__("P2EWeaponMenu: WeaponList.length: ", string(WeaponSlots[Group].WeaponList.Length)));
	return;
}
