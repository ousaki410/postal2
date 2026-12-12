Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.ClientFinish'
simulated function ClientFinish()
{
	// End:0x3F
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		__NFUN_231__("Entered first if.");
		return;
	}
	// End:0x85
	if(__NFUN_130__(NeedsToReload(), HasAmmo()))
	{
		// End:0x66
		if(bThreeStageReload)
		{
			__NFUN_113__('PrepReload');			
		}
		else
		{
			__NFUN_113__('Reloading');
		}
		__NFUN_231__("Entered second if.");
		return;
	}
	// End:0x156
	if(__NFUN_129__(HasAmmo()))
	{
		// End:0xE6
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).bAutoSwitchOnEmpty))
		{
			Instigator.Controller.SwitchToBestWeapon();			
		}
		else
		{
			// End:0x11D
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToHands(true);
			}
		}
		// End:0x132
		if(bChangeWeapon)
		{
			__NFUN_113__(NoAmmoChangeState);
			return;			
		}
		else
		{
			PlayIdleAnim();
			__NFUN_113__('Idle');
			__NFUN_231__("Entered third if.");
			return;
		}
	}
	// End:0x169
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');		
	}
	else
	{
		// End:0x189
		if(Instigator.PressingFire())
		{
			global.Fire(0.0000000);			
		}
		else
		{
			// End:0x1A9
			if(Instigator.PressingAltFire())
			{
				global.AltFire(0.0000000);				
			}
			else
			{
				PlayIdleAnim();
				__NFUN_113__('Idle');
				__NFUN_231__("Entered fourth if.");
			}
		}
	}
	return;
}
