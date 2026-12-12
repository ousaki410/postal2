Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AnimalPart.ExplodeLimb'
function ExplodeLimb()
{
	local @NULL HitLocation;

	// End:0x50
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Exp = __NFUN_278__(Class'FX.CatExplosion',,, Location);
		// End:0x4D
		if(__NFUN_119__(Exp, none))
		{
			Exp.__NFUN_264__(ExplodeLimbSound,,,,, GetRandPitch());
		}		
	}
	else
	{
		__NFUN_278__(Class'FX.RocketSmokePuff',,, Location);
	}
	__NFUN_113__('Exploding');
	return;
}
