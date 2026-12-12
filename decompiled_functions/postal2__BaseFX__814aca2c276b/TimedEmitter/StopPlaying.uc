Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.TimedEmitter.StopPlaying'
function StopPlaying()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x6A [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		// End:0x49
		if(__NFUN_119__(SuperSpriteEmitter(Emitters[i]), none))
		{
			SuperSpriteEmitter(Emitters[i]).AllowParticleSpawn = false;
		}
		Emitters[i].RespawnDeadParticles = false;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	__NFUN_113__('FinishingUp');
	return;
}
