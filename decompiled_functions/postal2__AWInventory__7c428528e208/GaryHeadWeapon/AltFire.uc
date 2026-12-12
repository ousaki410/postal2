Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadWeapon.AltFire'
simulated function AltFire()
{
	local float Value;

	// End:0x4E
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Instigator), none), __NFUN_114__(Bot(Instigator.Controller), none)))
	{
		ServerAltFire();
		// End:0x4E
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			PlayAltFiring();
			__NFUN_113__('ClientFiring');
		}
	}
	return;
}
