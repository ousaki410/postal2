Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStreak.CalcStartupNeeds'
simulated function CalcStartupNeeds()
{
	local float newdist;

	NewMax = int(__NFUN_172__(newdist, DistToParticleRatio));
	// End:0x28
	if(__NFUN_150__(NewMax, 10))
	{
		NewMax = 10;
	}
	NewMax = Class'Postal2Game.P2GameInfo'.static.ModifyByFireDetail(NewMax);
	Emitters[0].ParticlesPerSecond = __NFUN_171__(1.4000000, float(NewMax));
	Emitters[0].InitialParticlesPerSecond = Emitters[0].ParticlesPerSecond;
	SuperSpriteEmitter(Emitters[0]).SetMaxParticles(NewMax);
	DoSoundAndLight();
	return;
}
