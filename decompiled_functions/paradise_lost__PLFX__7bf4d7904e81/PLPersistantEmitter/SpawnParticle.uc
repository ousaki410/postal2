Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.PLPersistantEmitter.SpawnParticle'
function SpawnParticle()
{
	local int Index;

	// End:0x2C
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Index, 0), __NFUN_150__(Index, Emitters.Length)), __NFUN_151__(Amount, 0)))
	{
		return;
	}
	Emitters[Index].SpawnParticle(Amount);
	return;
}
