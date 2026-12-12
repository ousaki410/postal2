Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.KissEmitter.Fading.BeginState'
event BeginState()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x55 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].ParticlesPerSecond = 0.0000000;
		Emitters[i].InitialParticlesPerSecond = 0.0000000;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
