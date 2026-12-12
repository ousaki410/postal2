Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadHomingProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x23
	if(__NFUN_114__(SeekTarget, none))
	{
		GenExplosion(Location, HitNormal, Wall);		
	}
	else
	{
		// End:0x4D
		if(__NFUN_130__(__NFUN_119__(Wall, none), Wall.bStatic))
		{
			PerformBounce(HitNormal);
		}
	}
	return;
}
