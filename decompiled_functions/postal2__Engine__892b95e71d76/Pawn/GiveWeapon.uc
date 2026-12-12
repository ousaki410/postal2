Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.GiveWeapon'
function GiveWeapon()
{
	local string aClassName;

	WeaponClass = Class<Weapon>(DynamicLoadObject(aClassName, Class'Core.Class'));
	// End:0x2E
	if(__NFUN_119__(FindInventoryType(WeaponClass), none))
	{
		return;
	}
	newWeapon = __NFUN_278__(WeaponClass);
	// End:0x57
	if(__NFUN_119__(newWeapon, none))
	{
		newWeapon.GiveTo(self);
	}
	return;
}
