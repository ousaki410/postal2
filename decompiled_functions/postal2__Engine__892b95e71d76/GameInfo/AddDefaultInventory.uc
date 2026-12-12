Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.AddDefaultInventory'
function AddDefaultInventory()
{
	local @NULL PlayerPawn;

	WeapClass = BaseMutator.GetDefaultWeapon();
	// End:0x99
	if(__NFUN_130__(__NFUN_119__(WeapClass, none), __NFUN_114__(PlayerPawn.FindInventoryType(WeapClass), none)))
	{
		newWeapon = __NFUN_278__(WeapClass,,, PlayerPawn.Location);
		// End:0x99
		if(__NFUN_119__(newWeapon, none))
		{
			newWeapon.GiveTo(PlayerPawn);
			newWeapon.BringUp();
			newWeapon.bCanThrow = false;
		}
	}
	SetPlayerDefaults(PlayerPawn);
	return;
}
