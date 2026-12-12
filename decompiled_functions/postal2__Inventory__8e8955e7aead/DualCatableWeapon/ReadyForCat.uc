Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.ReadyForCat'
function ReadyForCat()
{
	local bool ReturnValue;

	// End:0x3A
	if(__NFUN_130__(bAttachCat, __NFUN_132__(bDualWielding, __NFUN_130__(__NFUN_119__(RightWeapon, none), RightWeapon.bDualWielding))))
	{
		return false;		
	}
	else
	{
		return __NFUN_130__(__NFUN_130__(__NFUN_130__(AmmoType.HasAmmo(), __NFUN_154__(CatOnGun, 0)), __NFUN_129__(bPutCatOnGun)), __NFUN_281__('Idle'));
	}
	return;
}
