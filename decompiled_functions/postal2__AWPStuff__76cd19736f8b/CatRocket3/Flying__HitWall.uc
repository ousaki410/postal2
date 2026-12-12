Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.CatRocket3.Flying.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x2A
	if(__NFUN_130__(__NFUN_150__(BounceCount, 20), bDoBounces))
	{
		BounceOffSomething(HitNormal, Wall);		
	}
	else
	{
		WallExplosion(HitNormal, Wall);
	}
	return;
}
