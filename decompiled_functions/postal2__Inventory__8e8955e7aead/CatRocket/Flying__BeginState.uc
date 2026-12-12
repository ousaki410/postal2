Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatRocket.Flying.BeginState'
function BeginState()
{
	// End:0x24
	if(PhysicsVolume.bWaterVolume)
	{
		Velocity = __NFUN_213__(0.6000000, Velocity);
	}
	__NFUN_264__(CatStartFlying, 1, 1.0000000, false, 100.0000000, 1.0000000);
	__NFUN_280__(GetSoundDuration(CatStartFlying), false);
	__NFUN_260__('fall');
	return;
}
