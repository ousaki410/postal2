Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePuddle.ClientPrepExpansion'
simulated function ClientPrepExpansion()
{
	local float Count;

	SuperSpriteEmitter(Emitters[0]).SetMaxParticles(int(Count));
	Emitters[0].ParticlesPerSecond = __NFUN_171__(float(Emitters[0].MaxParticles), 1.3000000);
	Emitters[0].InitialParticlesPerSecond = Emitters[0].ParticlesPerSecond;
	return;
}
