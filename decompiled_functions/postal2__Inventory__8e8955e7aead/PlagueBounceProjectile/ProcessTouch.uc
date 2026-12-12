Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueBounceProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x56
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
	{
		// End:0x53
		if(__NFUN_119__(Other, Instigator))
		{
			GenExplosion(HitLocation, __NFUN_211__(__NFUN_226__(Velocity)), Other);
		}		
	}
	else
	{
		// End:0x88
		if(__NFUN_130__(Other.bStatic, bBounce))
		{
			BounceOffSomething(__NFUN_211__(Velocity), Other);			
		}
		else
		{
			// End:0xA3
			if(__NFUN_119__(Other, self))
			{
				Other.Bump(self);
			}
		}
	}
	return;
}
