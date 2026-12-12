Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.P2Emitter.SelfDestroy'
simulated function SelfDestroy()
{
	local bool bDisable;

	AutoDestroy = true;
	i = 0;
	J0x0F:

	// End:0x77 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].RespawnDeadParticles = false;
		Emitters[i].AutomaticInitialSpawning = false;
		// End:0x6D
		if(bDisable)
		{
			Emitters[i].Disabled = true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	return;
}
