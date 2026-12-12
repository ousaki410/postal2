Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.SetupMuzzleFlashEmitter'
simulated function SetupMuzzleFlashEmitter()
{
	// End:0x57
	if(__NFUN_130__(__NFUN_130__(Instigator.IsHumanControlled(), bSpawnMuzzleFlash), __NFUN_155__(int(MFType), 2)))
	{
		// End:0x51
		if(__NFUN_154__(CatOnGun, 1))
		{
			// End:0x4E
			if(__NFUN_119__(BloodMFClass, none))
			{
				PlayFireEffects(BloodMFClass);
			}			
		}
		else
		{
			super(P2Weapon).SetupMuzzleFlashEmitter();
		}
	}
	return;
}
