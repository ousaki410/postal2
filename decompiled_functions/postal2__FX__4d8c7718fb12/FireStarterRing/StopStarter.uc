Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterRing.StopStarter'
simulated function StopStarter()
{
	// End:0x2F
	if(__NFUN_119__(FireSource, none))
	{
		FireSource.StarterAtEnd(Emitters[0].SphereRadiusRange.Max);
	}
	TriggerNextPuddle();
	// End:0x73
	if(__NFUN_119__(Emitters[0], none))
	{
		bKillMeNow = true;
		Emitters[0].RespawnDeadParticles = false;
		Emitters[0].ParticlesPerSecond = 0.0000000;
	}
	// End:0x8D
	if(__NFUN_119__(GasSource, none))
	{
		GasSource.SlowlyDestroy();
	}
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	RadVel = 0.0000000;
	return;
}
