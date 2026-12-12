Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.SpinUp.Tick'
event Tick()
{
	local float DeltaTime;

	global.Tick(DeltaTime);
	DeltaSpeed = __NFUN_172__(__NFUN_171__(DeltaTime, __NFUN_175__(327680.0000000, 8192.0000000)), SpinUpTime);
	__NFUN_184__(BladeRotationRate, DeltaSpeed);
	// End:0x5B
	if(__NFUN_179__(BladeRotationRate, 327680.0000000))
	{
		BladeRotationRate = 327680.0000000;
		__NFUN_113__('Streaming');		
	}
	else
	{
		ReduceAmmo(__NFUN_171__(DeltaTime, __NFUN_172__(__NFUN_175__(BladeRotationRate, 8192.0000000), __NFUN_175__(327680.0000000, 8192.0000000))));
		CheckToDoHit(__NFUN_171__(DeltaTime, __NFUN_172__(__NFUN_175__(BladeRotationRate, 8192.0000000), __NFUN_175__(327680.0000000, 8192.0000000))));
	}
	// End:0xDF
	if(__NFUN_132__(__NFUN_129__(Instigator.PressingFire()), __NFUN_129__(AmmoType.HasAmmo())))
	{
		EndStreaming();
		ServerEndStreaming();
	}
	return;
}
