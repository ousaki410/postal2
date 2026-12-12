Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.SparkHit'
function SparkHit()
{
	local @NULL HitLocation;

	spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun',,, HitLocation);
	spark1.FitToNormal(__NFUN_211__(__NFUN_226__(Momentum)));
	// End:0x5A
	if(__NFUN_151__(int(PlayRicochet), 0))
	{
		spark1.__NFUN_264__(RicHit[__NFUN_167__(2)],,,,, GetRandPitch());
	}
	return;
}
