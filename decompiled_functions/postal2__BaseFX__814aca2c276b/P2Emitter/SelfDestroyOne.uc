Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.P2Emitter.SelfDestroyOne'
simulated function SelfDestroyOne()
{
	local int StopI;

	// End:0x61
	if(__NFUN_150__(StopI, Emitters.Length))
	{
		Emitters[StopI].RespawnDeadParticles = false;
		Emitters[StopI].ParticlesPerSecond = 0.0000000;
		// End:0x61
		if(bDisable)
		{
			Emitters[StopI].Disabled = true;
		}
	}
	return;
}
