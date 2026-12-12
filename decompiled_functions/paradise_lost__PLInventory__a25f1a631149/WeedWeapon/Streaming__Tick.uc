Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.Streaming.Tick'
event Tick()
{
	local float Delta;

	global.Tick(Delta);
	BladeRotationRate = 327680.0000000;
	ReduceAmmo(Delta);
	CheckToDoHit(Delta);
	// End:0x62
	if(__NFUN_132__(__NFUN_129__(Instigator.PressingFire()), __NFUN_129__(AmmoType.HasAmmo())))
	{
		EndStreaming();
		ServerEndStreaming();
	}
	return;
}
