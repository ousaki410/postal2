Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GasCanWeapon.Streaming.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x2A
	if(NotDedOnServer())
	{
		// End:0x2A
		if(__NFUN_129__(Instigator.PressingFire()))
		{
			xCallEndStream();
			__NFUN_113__('EndStream');
		}
	}
	// End:0x6A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()), __NFUN_119__(gaspour, none)))
	{
		SnapGasPourToGun();
		ReduceAmmo(DeltaTime);		
	}
	else
	{
		xCallEndStream();
		__NFUN_113__('EndStream');
	}
	return;
}
