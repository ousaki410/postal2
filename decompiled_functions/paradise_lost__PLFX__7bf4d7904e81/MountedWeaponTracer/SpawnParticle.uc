Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MountedWeaponTracer.SpawnParticle'
function SpawnParticle()
{
	local int Index;

	__NFUN_165__(SpawnCount);
	// End:0x3B
	if(__NFUN_132__(__NFUN_154__(SpawnCount, TracerFrequency), __NFUN_150__(TracerFrequency, 2)))
	{
		SpawnCount = 0;
		super.SpawnParticle(Index, Amount);
	}
	return;
}
