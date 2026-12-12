Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.MachineGunAmmoBox.Pickup.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x74
	if(ValidTouch(Other))
	{
		WeaponAmmo = Ammunition(Pawn(Other).FindInventoryType(InventoryType));
		// End:0x71
		if(__NFUN_119__(WeaponAmmo, none))
		{
			WeaponAmmo.AmmoAmount = __NFUN_249__(__NFUN_146__(WeaponAmmo.AmmoAmount, AmmoAmount), WeaponAmmo.MaxAmmo);
		}
		__NFUN_279__();
	}
	return;
}
