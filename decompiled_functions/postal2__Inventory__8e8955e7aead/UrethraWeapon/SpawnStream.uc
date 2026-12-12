Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.UrethraWeapon.SpawnStream'
function SpawnStream()
{
	// End:0x12
	if(__NFUN_114__(UrethraAmmoInv(AmmoType), none))
	{
		return;
	}
	ForceEndFire();
	// End:0x4C
	if(UrethraAmmoInv(AmmoType).IsBloodied())
	{
		UrineStream = __NFUN_278__(Class'FX.BloodyUrinePourFeeder', Instigator,,, Rotation);		
	}
	else
	{
		// End:0x7A
		if(IsInfected())
		{
			UrineStream = __NFUN_278__(Class'FX.GonorrheaPourFeeder', Instigator,,, Rotation);
			bSighed = true;			
		}
		else
		{
			// End:0x199
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
			{
				UrineStream = __NFUN_278__(UrineFeederClassEnhanced[int(UrineTypeEnhanced[CurrentUrineType])], Instigator,,, Rotation);
				FluidPourFeeder(UrineStream).InitialPourSpeed = Class'FX.UrinePourFeeder'.default.InitialPourSpeed;
				FluidPourFeeder(UrineStream).InitialSpeedZPlus = Class'FX.UrinePourFeeder'.default.InitialSpeedZPlus;
				UrineStream.LifeSpan = Class'FX.UrinePourFeeder'.default.LifeSpan;
				// End:0x18B
				if(__NFUN_155__(int(UrineTypeEnhanced[CurrentUrineType]), int(2)))
				{
					AmmoUseRate = __NFUN_171__(2.0000000, default.AmmoUseRate);					
				}
				else
				{
					AmmoUseRate = default.AmmoUseRate;
				}				
			}
			else
			{
				UrineStream = __NFUN_278__(Class'FX.UrinePourFeeder', Instigator,,, Rotation);
			}
		}
	}
	// End:0x20B
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		PlayerController(Instigator.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Instigator.Controller), 'TakeAPiss');
	}
	UrineStream.MyDamageType = Class'FX.UrinePourFeeder'.default.MyDamageType;
	// End:0x314
	if(bElephantMode)
	{
		AmmoUseRate = __NFUN_171__(2.0000000, default.AmmoUseRate);
		FluidPourFeeder(UrineStream).InitialPourSpeed = __NFUN_171__(Class'FX.UrinePourFeeder'.default.InitialPourSpeed, ElephantPourSpeedMult);
		__NFUN_182__(UrineStream.Emitters[0].StartVelocityRange.X.Min, ElephantPourSpeedMult);
		__NFUN_182__(UrineStream.Emitters[0].StartVelocityRange.X.Max, ElephantPourSpeedMult);
		__NFUN_182__(UrineStream.Emitters[0].StartSizeRange.X.Min, ElephantParticleScaleMult);
		__NFUN_182__(UrineStream.Emitters[0].StartSizeRange.X.Max, ElephantParticleScaleMult);
	}
	SnapUrineStreamToGun(true);
	return;
}
