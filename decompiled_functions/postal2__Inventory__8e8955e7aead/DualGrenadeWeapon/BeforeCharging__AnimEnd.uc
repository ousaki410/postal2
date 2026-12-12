Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualGrenadeWeapon.BeforeCharging.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x7C
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, ChargeTime), 0.3000000)))
	{
		// End:0x75
		if(NotDedOnServer())
		{
			// End:0x75
			if(__NFUN_129__(Instigator.PressingFire()))
			{
				ServerStartChargeTime();
			}
		}
		__NFUN_113__('Charging');
	}
	return;
}
