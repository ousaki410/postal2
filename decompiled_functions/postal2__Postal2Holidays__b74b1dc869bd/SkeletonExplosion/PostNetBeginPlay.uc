Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonExplosion.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local int i;

	super(Actor).PostNetBeginPlay();
	// End:0x57
	if(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		i = 0;
		J0x26:

		// End:0x57 [Loop If]
		if(__NFUN_150__(i, Emitters.Length))
		{
			Emitters[i].Disabled = true;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x26;
		}
	}
	return;
}
