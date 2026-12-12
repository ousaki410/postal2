Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.CowRocket.Flying.Explode'
simulated function Explode()
{
	local @NULL HitLocation;

	// End:0xC3
	if(__NFUN_129__(bExploded))
	{
		// End:0xA9
		if(Class'Postal2Game.P2Player'.static.BloodMode())
		{
			Exp = __NFUN_278__(Class'FX.PawnExplosion',,, HitLocation);
			Exp.FitToNormal(HitNormal);
			usecoords = GetBoneCoords('Bip01 Head');
			__NFUN_278__(Class'AWEffects.CowHeadExplode',,, usecoords.Origin);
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
