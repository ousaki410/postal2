Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	mydir = __NFUN_226__(Velocity);
	hitdot = __NFUN_219__(mydir, HitNormal);
	// End:0x54
	if(__NFUN_130__(__NFUN_176__(HitNormal.Z, -0.5000000), __NFUN_176__(__NFUN_186__(hitdot), 0.4000000)))
	{
		PerformBounce(HitNormal);		
	}
	else
	{
		GenExplosion(Location, HitNormal, none);
	}
	return;
}
