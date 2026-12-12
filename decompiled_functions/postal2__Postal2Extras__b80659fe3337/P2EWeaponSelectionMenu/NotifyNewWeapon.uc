Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.NotifyNewWeapon'
simulated function NotifyNewWeapon()
{
	local @NULL newWeapon;

	Group = __NFUN_249__(__NFUN_147__(int(newWeapon.InventoryGroup), 1), 4);
	WeaponSlots[Group].WeaponList.Insert(WeaponSlots[Group].WeaponList.Length, 1);
	WeaponSlots[Group].WeaponList[__NFUN_147__(WeaponSlots[Group].WeaponList.Length, 1)] = newWeapon;
	__NFUN_231__(__NFUN_112__("P2EWeaponMenu: Added ", string(WeaponSlots[Group].WeaponList[__NFUN_147__(WeaponSlots[Group].WeaponList.Length, 1)])));
	__NFUN_231__(__NFUN_112__("P2EWeaponMenu: WeaponList.length: ", string(WeaponSlots[Group].WeaponList.Length)));
	return;
}
