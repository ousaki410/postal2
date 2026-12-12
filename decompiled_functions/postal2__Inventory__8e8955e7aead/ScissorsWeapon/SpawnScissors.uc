Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsWeapon.SpawnScissors'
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
			sic = __NFUN_278__(Class'Inventory.ScissorsAltProjectile', Instigator,, StartTrace, AdjustedAim);			
		}
		else
		{
			sic = __NFUN_278__(Class'Inventory.ScissorsProjectile', Instigator,, StartTrace, AdjustedAim);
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
	// End:0x16B
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
