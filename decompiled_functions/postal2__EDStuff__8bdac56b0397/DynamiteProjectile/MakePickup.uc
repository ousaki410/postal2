Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteProjectile.MakePickup'
simulated function MakePickup()
{
	local @NULL Other;

	// End:0xF6
	if(__NFUN_130__(bBouncedOnce, __NFUN_119__(Other, none)))
	{
		// End:0xF3
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			gp = __NFUN_278__(Class'EDStuff.DynamitePickup',,, Other.Location);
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
