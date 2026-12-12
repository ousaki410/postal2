Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueProjectile.Eject.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x6B
	if(__NFUN_119__(PlagueProjectile(Other), none))
	{
		GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
		PlagueProjectile(Other).GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(Other.Location, HitLocation)), self);		
	}
	else
	{
		// End:0xCF
		if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
		{
			// End:0xCC
			if(__NFUN_119__(Other, Instigator))
			{
				GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
			}			
		}
		else
		{
			// End:0xEF
			if(__NFUN_114__(Projectile(Other), none))
			{
				Other.Bump(self);
			}
		}
	}
	return;
}
