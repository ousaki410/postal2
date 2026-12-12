Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterFollow.StopStarter'
function StopStarter()
{
	local bool TriggerNext;

	// End:0x1F
	if(__NFUN_119__(FireSource, none))
	{
		FireSource.StarterAtEnd(0.0000000);
	}
	// End:0x2E
	if(TriggerNext)
	{
		TriggerNextPuddle();
	}
	AutoDestroy = true;
	// End:0x7A
	if(__NFUN_130__(__NFUN_151__(Emitters.Length, 0), __NFUN_119__(Emitters[0], none)))
	{
		Emitters[0].RespawnDeadParticles = false;
		Emitters[0].ParticlesPerSecond = 0.0000000;
	}
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	return;
}
