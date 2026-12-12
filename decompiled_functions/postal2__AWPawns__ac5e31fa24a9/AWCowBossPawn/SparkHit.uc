Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.SparkHit'
function SparkHit()
{
	local @NULL HitLocation;

	// End:0x6D
	if(__NFUN_119__(sparkclass, none))
	{
		spark1 = __NFUN_278__(sparkclass,,, HitLocation);
		spark1.FitToNormal(__NFUN_211__(__NFUN_226__(Momentum)));
		// End:0x6D
		if(__NFUN_151__(int(PlayRicochet), 0))
		{
			spark1.__NFUN_264__(RicHit[__NFUN_167__(2)],, 255.0000000,, 800.0000000, GetRandPitch());
		}
	}
	return;
}
