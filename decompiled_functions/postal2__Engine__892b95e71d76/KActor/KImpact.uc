Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.KActor.KImpact'
event KImpact()
{
	local @NULL Other;

	// End:0x7D
	if(__NFUN_177__(Level.TimeSeconds, __NFUN_174__(LastImpactTime, ImpactInterval)))
	{
		numSounds = ImpactSounds.Length;
		// End:0x69
		if(__NFUN_151__(numSounds, 0))
		{
			soundNum = __NFUN_167__(numSounds);
			__NFUN_264__(ImpactSounds[soundNum],, ImpactVolume,,, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.0800000)));
		}
		LastImpactTime = Level.TimeSeconds;
	}
	return;
}
