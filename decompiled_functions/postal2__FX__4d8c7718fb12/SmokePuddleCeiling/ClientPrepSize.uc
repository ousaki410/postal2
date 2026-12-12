Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokePuddleCeiling.ClientPrepSize'
simulated function ClientPrepSize()
{
	local float UseRadius;

	Emitters[0].SphereRadiusRange.Max = UseRadius;
	// End:0xF1
	if(__NFUN_181__(Count, float(0)))
	{
		SuperSpriteEmitter(Emitters[0]).SetMaxParticles(int(Count));
		Emitters[0].ParticlesPerSecond = __NFUN_171__(float(Emitters[0].MaxParticles), 0.1000000);
		// End:0x9D
		if(__NFUN_176__(Emitters[0].ParticlesPerSecond, float(0)))
		{
			Emitters[0].ParticlesPerSecond = 1.0000000;
		}
		Emitters[0].InitialParticlesPerSecond = Emitters[0].ParticlesPerSecond;
		SuperSpriteEmitter(Emitters[0]).LocationShapeExtend = 2;
		WindCheckDist = __NFUN_171__(3.0000000, UseRadius);
		CheckWallsForWind();		
	}
	else
	{
		Emitters[0].Disabled = true;
	}
	return;
}
