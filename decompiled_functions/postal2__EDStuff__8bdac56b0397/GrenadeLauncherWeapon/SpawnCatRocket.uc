Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.SpawnCatRocket'
function SpawnCatRocket()
{
	local @NULL Instigator;

	// End:0x133
	if(bAltFiring)
	{
		catr = __NFUN_278__(CatRocketClass, Instigator,, StartLoc, StartRot);
		// End:0x130
		if(__NFUN_119__(catr, none))
		{
			catr.bDoBounces = true;
			catr.Instigator = Instigator;
			catr.AddRelativeVelocity(Instigator.Velocity);
			catr.speed = 6000.0000000;
			catr.MaxSpeed = 6000.0000000;
			catr.Skins[0] = CatSkin;
			// End:0x11C
			if(__NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer), __NFUN_119__(CatRocketGrenade(catr), none)))
			{
				CatRocketGrenade(catr).MaxBounces = 50;
			}
			P2AmmoInv(AmmoType).UseAmmoForShot();
		}		
	}
	else
	{
		CatG = __NFUN_278__(CatGrenadeClass,,, StartLoc, StartRot);
		// End:0x2A2
		if(__NFUN_119__(CatG, none))
		{
			Dir = Vector(Instigator.GetViewRotation());
			usevel = __NFUN_213__(float(2000), Dir);
			// End:0x199
			if(__NFUN_119__(HandGrenade, none))
			{
				GrenadeScale = 0.9000000;
			}
			// End:0x250
			if(__NFUN_130__(__NFUN_114__(CatG.Controller, none), __NFUN_151__(CatG.Health, 0)))
			{
				// End:0x1F7
				if(__NFUN_119__(CatG.ControllerClass, none))
				{
					CatG.Controller = __NFUN_278__(CatG.ControllerClass);
				}
				// End:0x241
				if(__NFUN_119__(CatG.Controller, none))
				{
					CatG.Controller.Possess(CatG);
					CatG.Controller.__NFUN_113__('FallingGrenade');
				}
				CatG.CheckForAIScript();
			}
			CatG.AddVelocity(usevel);
			CatG.AddGrenade(GrenadeScale);
			CatG.Skins[0] = CatSkin;
			P2AmmoInv(AmmoType).UseAmmoForShot();
		}
	}
	return;
}
