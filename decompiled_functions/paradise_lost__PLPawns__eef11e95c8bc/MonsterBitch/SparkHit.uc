Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.SparkHit'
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
