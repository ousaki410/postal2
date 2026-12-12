Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.SpawnStream'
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
			// End:0x128
			if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
			{
				UrineStream = __NFUN_278__(Class'FX.NapalmPourFeeder', Instigator,,, Rotation);
				NapalmPourFeeder(UrineStream).InitialPourSpeed = Class'FX.UrinePourFeeder'.default.InitialPourSpeed;
				NapalmPourFeeder(UrineStream).InitialSpeedZPlus = Class'FX.UrinePourFeeder'.default.InitialSpeedZPlus;
				AmmoUseRate = __NFUN_171__(2.0000000, default.AmmoUseRate);				
			}
			else
			{
				// End:0x15E
				if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
				{
					UrineStream = __NFUN_278__(Class'FX.UrinePourFeeder', Instigator,,, Rotation);					
				}
				else
				{
					UrineStream = __NFUN_278__(Class'FX.UrinePourFeederMP', Instigator,,, Rotation);
				}
			}
		}
	}
	UrineStream.MyDamageType = Class'FX.UrinePourFeeder'.default.MyDamageType;
	SnapUrineStreamToGun(true);
	return;
}
