Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokeStreak.CalcParticleNeed'
simulated function CalcParticleNeed()
{
	local float newdist;

	NewMax = int(__NFUN_172__(newdist, float(4)));
	// End:0x27
	if(__NFUN_150__(NewMax, 12))
	{
		NewMax = 12;
	}
	NewMax = Class'Postal2Game.P2GameInfo'.static.ModifyBySmokeDetail(NewMax);
	// End:0xD8
	if(__NFUN_151__(NewMax, 0))
	{
		Emitters[0].ParticlesPerSecond = __NFUN_171__(0.0250000, float(NewMax));
		// End:0x99
		if(__NFUN_176__(Emitters[0].ParticlesPerSecond, float(0)))
		{
			Emitters[0].ParticlesPerSecond = 1.0000000;
		}
		Emitters[0].InitialParticlesPerSecond = Emitters[0].ParticlesPerSecond;
		SuperSpriteEmitter(Emitters[0]).SetMaxParticles(NewMax);		
	}
	else
	{
		Emitters[0].Disabled = true;
	}
	return;
}
