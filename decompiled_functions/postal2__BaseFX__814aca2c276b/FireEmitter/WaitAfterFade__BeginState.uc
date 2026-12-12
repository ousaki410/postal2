Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.WaitAfterFade.BeginState'
simulated function BeginState()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x6A [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].RespawnDeadParticles = false;
		// End:0x60
		if(__NFUN_119__(SuperSpriteEmitter(Emitters[i]), none))
		{
			SuperSpriteEmitter(Emitters[i]).AllowParticleSpawn = false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	LifeSpan = WaitAfterFadeTime;
	return;
}
