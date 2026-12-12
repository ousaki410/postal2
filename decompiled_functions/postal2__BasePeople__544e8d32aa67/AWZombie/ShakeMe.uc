Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.ShakeMe'
function ShakeMe()
{
	local @NULL kmom;

	// End:0x5E
	if(__NFUN_130__(__NFUN_119__(KarmaParamsSkel(KParams), none), __NFUN_154__(int(Physics), int(14))))
	{
		RagDollStartTime = Level.TimeSeconds;
		kmom.Z = ShakeMag;
		KAddImpulse(kmom, Location, 'MALE01 pelvis');		
	}
	else
	{
		__NFUN_294__(GetAnimDeathCrawlDeath(), 0.2000000, 12);
	}
	return;
}
