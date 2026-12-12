Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.MakeCured'
function MakeCured()
{
	// End:0x1A
	if(__NFUN_119__(AmmoType.Class, Class'Inventory.GonorrheaAmmoInv'))
	{
		return;
	}
	// End:0x60
	if(__NFUN_119__(Instigator, none))
	{
		AmmoType.DetachFromPawn(Instigator);
		Instigator.DeleteInventory(AmmoType);
		AmmoType.__NFUN_279__();
		AmmoType = none;
	}
	GiveAmmo(Instigator);
	UrethraAmmoInv(AmmoType).bReadyForUse = true;
	ChangeStream();
	return;
}
