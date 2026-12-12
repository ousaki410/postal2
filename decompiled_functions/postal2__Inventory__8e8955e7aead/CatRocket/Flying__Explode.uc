Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatRocket.Flying.Explode'
simulated function Explode()
{
	local @NULL HitLocation;

	// End:0xB9
	if(__NFUN_129__(bExploded))
	{
		// End:0x26
		if(bCrazyCat)
		{
			SpawnCrazyCat(HitLocation, HitNormal);
			return;
		}
		// End:0x9F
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
		bExploded = true;
		__NFUN_279__();
	}
	return;
}
