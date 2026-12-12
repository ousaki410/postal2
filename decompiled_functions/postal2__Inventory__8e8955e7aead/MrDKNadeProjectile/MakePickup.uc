Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MrDKNadeProjectile.MakePickup'
simulated function MakePickup()
{
	local @NULL Other;

	// End:0xF6
	if(__NFUN_130__(bBouncedOnce, __NFUN_119__(Other, none)))
	{
		// End:0xF3
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			gp = __NFUN_278__(Class'Inventory.MrDKNadePickup',,, Other.Location);
			// End:0xF0
			if(__NFUN_119__(gp, none))
			{
				gp.RespawnTime = 0.0000000;
				gp.AmmoGiveCount = 1;
				gp.MPAmmoGiveCount = 1;
				gp.__NFUN_113__('Pickup');
				gp.Touch(Other);
				gp.__NFUN_279__();
				// End:0xF0
				if(__NFUN_132__(__NFUN_132__(__NFUN_114__(gp, none), gp.bDeleteMe), __NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer))))
				{
					__NFUN_279__();
				}
			}			
		}
		else
		{
			__NFUN_279__();
		}
	}
	return;
}
