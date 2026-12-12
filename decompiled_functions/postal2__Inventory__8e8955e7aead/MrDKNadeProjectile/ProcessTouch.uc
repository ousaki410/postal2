Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MrDKNadeProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x105
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
	{
		// End:0xC6
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bArmed), __NFUN_119__(MrDKNadeAltProjectile(self), none)), Pawn(Other).bCanPickupInventory), MadeMe(Pawn(Other))))
		{
			// End:0xC1
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
			{
				MakePickup(Pawn(Other));
				// End:0xBE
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
			// End:0x102
			if(__NFUN_129__(RelatedToMe(Pawn(Other))))
			{
				GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
			}
		}		
	}
	else
	{
		// End:0x17A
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
