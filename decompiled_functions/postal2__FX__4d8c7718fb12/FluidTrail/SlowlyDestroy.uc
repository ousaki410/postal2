Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.SlowlyDestroy'
function SlowlyDestroy()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x66 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		SuperSpriteEmitter(Emitters[i]).SetLiveParticleTimes(Emitters[i].FadeOutStartTime);
		Emitters[i].RespawnDeadParticles = false;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x7F
	if(__NFUN_177__(LifeSpan, float(5)))
	{
		LifeSpan = 5.0000000;
	}
	return;
}
