Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagWeapon.SpawnScissors'
function SpawnScissors()
{
	local bool bMakeSpinner;

	// End:0x14F
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		// End:0xB6
		if(bMakeSpinner)
		{
			TurnOffHint();
			sic = __NFUN_278__(Class'PLInventory.BeanBagGunProjectile', Instigator,, StartTrace, AdjustedAim);			
		}
		else
		{
			sic = __NFUN_278__(Class'PLInventory.BeanBagGunProjectile', Instigator,, StartTrace, AdjustedAim);
		}
		// End:0xF3
		if(__NFUN_119__(sic, none))
		{
			P2AmmoInv(AmmoType).UseAmmoForShot();
		}
		// End:0x14F
		if(__NFUN_119__(Instigator, none))
		{
			p2p = P2Player(Instigator.Controller);
			// End:0x14F
			if(__NFUN_119__(p2p, none))
			{
				p2p.ClientShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
			}
		}
	}
	return;
}
