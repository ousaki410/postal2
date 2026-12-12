Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.CatRocketGrenade.Flying.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x2D
	if(__NFUN_130__(__NFUN_150__(BounceCount, MaxBounces), bDoBounces))
	{
		BounceOffSomething(HitNormal, Wall);		
	}
	else
	{
		WallExplosion(HitNormal, Wall);
	}
	return;
}
