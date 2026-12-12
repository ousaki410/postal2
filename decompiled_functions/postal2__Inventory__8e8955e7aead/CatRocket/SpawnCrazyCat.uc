Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatRocket.SpawnCrazyCat'
function SpawnCrazyCat()
{
	local @NULL HitLocation;

	__NFUN_231__(__NFUN_168__(string(self), "SpawnCrazyCat()"));
	// End:0x5C
	if(__NFUN_114__(CrazyCatClass, none))
	{
		CrazyCatClass = Class<AnimalPawn>(DynamicLoadObject("AWPStuff.CatRocketPawn", Class'Core.Class'));
		default.CrazyCatClass = CrazyCatClass;
	}
	// End:0x296
	if(__NFUN_129__(bExploded))
	{
		// End:0xEC
		if(__NFUN_129__(bSpawned))
		{
			__NFUN_231__(__NFUN_168__(string(self), "SpawnCrazyCat() -- Spawning"));
			CrazyCat = __NFUN_278__(CrazyCatClass,,, Location, Rotation);
			// End:0xE4
			if(__NFUN_114__(CrazyCat, none))
			{
				CrazyCat = __NFUN_278__(CrazyCatClass,,, __NFUN_215__(Location, vect(0.0000000, 0.0000000, 20.0000000)), Rotation);
			}
			bSpawned = true;
		}
		// End:0x1D3
		if(__NFUN_119__(CrazyCat, none))
		{
			// End:0x110
			if(__NFUN_114__(Skins[0], none))
			{
				CrazyCat.__NFUN_279__();
			}
			CrazyCat.Skins[0] = Skins[0];
			// End:0x1D0
			if(__NFUN_130__(__NFUN_114__(CrazyCat.Controller, none), __NFUN_151__(CrazyCat.Health, 0)))
			{
				// End:0x186
				if(__NFUN_119__(CrazyCat.ControllerClass, none))
				{
					CrazyCat.Controller = __NFUN_278__(CrazyCat.ControllerClass);
				}
				// End:0x1D0
				if(__NFUN_119__(CrazyCat.Controller, none))
				{
					CrazyCat.Controller.Possess(CrazyCat);
					CrazyCat.Controller.__NFUN_113__('FallingStartDervishRocket');
				}
			}			
		}
		else
		{
			__NFUN_231__(__NFUN_168__(string(self), "SpawnCrazyCat() --  Falied to spawn it!"));
			// End:0x27C
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				Exp = __NFUN_278__(Class'FX.CatExplosion',,, HitLocation);
				Exp.FitToNormal(HitNormal);
				newRot = Rotator(__NFUN_211__(HitNormal));
				newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
				__NFUN_278__(Class'Postal2Game.BloodMachineGunSplat', self,, HitLocation, newRot);				
			}
			else
			{
				__NFUN_278__(Class'FX.RocketSmokePuff',,, Location);
			}
		}
		bExploded = true;
		__NFUN_279__();
	}
	return;
}
