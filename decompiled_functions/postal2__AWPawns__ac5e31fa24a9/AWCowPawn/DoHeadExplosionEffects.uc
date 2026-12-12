Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.DoHeadExplosionEffects'
function DoHeadExplosionEffects()
{
	local @NULL usec;

	headeffects = __NFUN_278__(HeadExplodeClass,,, usec.Origin);
	headeffects.__NFUN_264__(ExplodeHeadSound,,,, 100.0000000, __NFUN_175__(GetRandPitch(), 0.3000000));
	// End:0x85
	if(__NFUN_119__(HeadChunkClass, none))
	{
		chunkeffects = __NFUN_278__(HeadChunkClass,,, usec.Origin);
		// End:0x85
		if(__NFUN_129__(chunkeffects.SetupHeight()))
		{
			chunkeffects.__NFUN_279__();
		}
	}
	return;
}
