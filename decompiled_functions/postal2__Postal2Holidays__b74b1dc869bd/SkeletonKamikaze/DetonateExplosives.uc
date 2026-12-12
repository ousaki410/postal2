Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikaze.DetonateExplosives'
function DetonateExplosives()
{
	// End:0x13
	if(__NFUN_119__(ExplosionEmitterClass, none))
	{
		__NFUN_278__(ExplosionEmitterClass);
	}
	// End:0x2A
	if(__NFUN_119__(Controller, none))
	{
		Controller.__NFUN_279__();
	}
	ChunkUp(0);
	return;
}
