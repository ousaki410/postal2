Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x100
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
	{
		// End:0xB8
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bArmed), Pawn(Other).bCanPickupInventory), MadeMe(Pawn(Other))))
		{
			// End:0xB3
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
			{
				MakePickup(Pawn(Other));
				// End:0xB0
				if(bDeleteMe)
				{
					return;
				}				
			}
			else
			{
				return;
			}			
		}
		else
		{
			// End:0xFD
			if(__NFUN_129__(RelatedToMe(Pawn(Other))))
			{
				// End:0xFD
				if(bArmed)
				{
					GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
				}
			}
		}		
	}
	else
	{
		// End:0x175
		if(Other.bStatic)
		{
			smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(__NFUN_226__(__NFUN_216__(HitLocation, Other.Location))));
			smoke1.__NFUN_264__(GrenadeBounce,,,, TransientSoundRadius, GetRandPitch());
			BounceRecoil(__NFUN_211__(__NFUN_226__(Velocity)));			
		}
		else
		{
			Other.Bump(self);
		}
	}
	return;
}
