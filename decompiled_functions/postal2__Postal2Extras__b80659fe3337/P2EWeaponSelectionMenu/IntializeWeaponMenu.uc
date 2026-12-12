Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.IntializeWeaponMenu'
function IntializeWeaponMenu()
{
	local @NULL P;

	Inv = P.Inventory;
	J0x14:

	// End:0x56 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x3F
		if(__NFUN_119__(Weapon(Inv), none))
		{
			NotifyNewWeapon(Weapon(Inv));
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	__NFUN_231__(__NFUN_112__(string(self), ": Initialized Weapon Menu"));
	return;
}
