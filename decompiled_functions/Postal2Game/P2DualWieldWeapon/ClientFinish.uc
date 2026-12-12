Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.ClientFinish'
simulated function ClientFinish()
{
	// End:0x32
	if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
	{
		super.ClientFinish();
		// End:0x30
		if(__NFUN_129__(bChangeWeapon))
		{
			HandleDualFire();
		}
		return;
	}
	// End:0x5C
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0x87
	if(__NFUN_130__(NeedsToReload(), P2AmmoInv(AmmoType).HasAmmoFinished()))
	{
		__NFUN_113__('Reloading');
		return;
	}
	// End:0x151
	if(__NFUN_129__(P2AmmoInv(AmmoType).HasAmmoFinished()))
	{
		// End:0xF6
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).bAutoSwitchOnEmpty))
		{
			Instigator.Controller.SwitchToBestWeapon();			
		}
		else
		{
			// End:0x12D
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToHands(true);
			}
		}
		// End:0x142
		if(bChangeWeapon)
		{
			__NFUN_113__(NoAmmoChangeState);
			return;			
		}
		else
		{
			PlayIdleAnim();
			__NFUN_113__('Idle');
			return;
		}
	}
	// End:0x164
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');		
	}
	else
	{
		HandleDualFire();
	}
	return;
}
