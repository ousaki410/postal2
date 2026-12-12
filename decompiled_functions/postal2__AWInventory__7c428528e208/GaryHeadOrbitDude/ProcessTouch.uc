Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadOrbitDude.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x27
	if(__NFUN_114__(Owner, none))
	{
		GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);		
	}
	else
	{
		// End:0x146
		if(__NFUN_119__(Owner, Other))
		{
			// End:0xA0
			if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
			{
				// End:0x9D
				if(__NFUN_129__(RelatedToMe(Pawn(Other))))
				{
					GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
				}				
			}
			else
			{
				// End:0x146
				if(__NFUN_119__(Other, none))
				{
					// End:0x112
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(ProjHitDamage, none)), __NFUN_114__(VomitProjectile(Other), none)))
					{
						Other.TakeDamage(1000, none, Other.Location, vect(0.0000000, 0.0000000, 1.0000000), ProjHitDamage);						
					}
					else
					{
						// End:0x136
						if(Other.bStatic)
						{
							PerformBounce(__NFUN_211__(__NFUN_226__(Velocity)));							
						}
						else
						{
							Other.Bump(self);
						}
					}
				}
			}
		}
	}
	return;
}
