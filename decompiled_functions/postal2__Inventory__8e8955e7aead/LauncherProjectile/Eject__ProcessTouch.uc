Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.Eject.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x50
	if(__NFUN_130__(__NFUN_119__(LauncherProjectile(Other), none), __NFUN_132__(__NFUN_114__(Instigator, LauncherProjectile(Other).Instigator), __NFUN_114__(Dropper, LauncherProjectile(Other).Dropper))))
	{
		return;
	}
	// End:0xBB
	if(__NFUN_119__(LauncherProjectile(Other), none))
	{
		GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
		LauncherProjectile(Other).GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(Other.Location, HitLocation)), self);		
	}
	else
	{
		// End:0x125
		if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
		{
			// End:0x122
			if(__NFUN_129__(RelatedToMe(Pawn(Other))))
			{
				GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
			}			
		}
		else
		{
			// End:0x145
			if(__NFUN_114__(Projectile(Other), none))
			{
				Other.Bump(self);
			}
		}
	}
	return;
}
