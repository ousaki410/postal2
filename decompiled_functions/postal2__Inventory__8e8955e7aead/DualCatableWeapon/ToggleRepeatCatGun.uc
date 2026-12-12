Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.ToggleRepeatCatGun'
function ToggleRepeatCatGun()
{
	local bool bOn;

	// End:0x14
	if(bOn)
	{
		RepeatCatGun = 1;		
	}
	else
	{
		RepeatCatGun = 0;
	}
	// End:0x52
	if(__NFUN_154__(int(RepeatCatGun), 1))
	{
		CatAmmoLeft = 1;
		// End:0x4F
		if(__NFUN_154__(CatOnGun, 0))
		{
			SwapCatOn();
			CatOnGun = 1;
			__NFUN_113__('Idle');
		}		
	}
	else
	{
		// End:0x78
		if(__NFUN_154__(CatOnGun, 1))
		{
			CatAmmoLeft = 0;
			SwapCatOff();
			CatOnGun = 0;
			__NFUN_113__('Idle');
		}
	}
	return;
}
