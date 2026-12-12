Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ClientFinish'
simulated function ClientFinish()
{
	// End:0x2A
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0x47
	if(__NFUN_130__(NeedsToReload(), HasAmmoFinished()))
	{
		__NFUN_113__('Reloading');
		return;
	}
	// End:0x103
	if(__NFUN_129__(HasAmmoFinished()))
	{
		// End:0xA8
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).bAutoSwitchOnEmpty))
		{
			Instigator.Controller.SwitchToBestWeapon();			
		}
		else
		{
			// End:0xDF
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToHands(true);
			}
		}
		// End:0xF4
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
	// End:0x116
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');		
	}
	else
	{
		// End:0x136
		if(Instigator.PressingFire())
		{
			global.Fire(0.0000000);			
		}
		else
		{
			// End:0x156
			if(Instigator.PressingAltFire())
			{
				global.AltFire(0.0000000);				
			}
			else
			{
				PlayIdleAnim();
				__NFUN_113__('Idle');
			}
		}
	}
	return;
}
