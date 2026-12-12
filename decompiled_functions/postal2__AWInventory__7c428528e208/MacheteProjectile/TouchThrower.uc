Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.TouchThrower'
function TouchThrower()
{
	local @NULL mpick;

	machweap = MacheteWeapon(Instigator.Weapon);
	// End:0x46
	if(__NFUN_119__(machweap, none))
	{
		bGaveBack = machweap.GiveBackBlade();
		// End:0x46
		if(bGaveBack)
		{
			__NFUN_279__();
		}
	}
	// End:0x70
	if(__NFUN_130__(bLudicrousMachete, PersonPawn(Instigator).bPlayer))
	{
		bKeepPickup = true;
	}
	// End:0x14A
	if(__NFUN_129__(bGaveBack))
	{
		mpick = __NFUN_278__(PickupClass,,, Instigator.Location);
		// End:0x14A
		if(__NFUN_119__(mpick, none))
		{
			mpick.RespawnTime = 0.0000000;
			mpick.__NFUN_113__('Pickup');
			mpick.Touch(Instigator);
			// End:0xF6
			if(bKeepPickup)
			{
				mpick.__NFUN_3970__(2);				
			}
			else
			{
				mpick.__NFUN_279__();
			}
			// End:0x14A
			if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(mpick, none), mpick.bDeleteMe), bKeepPickup), __NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer))))
			{
				__NFUN_279__();
			}
		}
	}
	return;
}
