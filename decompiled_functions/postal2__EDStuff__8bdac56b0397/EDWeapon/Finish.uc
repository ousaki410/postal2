Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.Finish'
function Finish()
{
	local bool bForce;

	// End:0x30
	if(__NFUN_130__(NeedsToReload(), HasAmmo()))
	{
		// End:0x27
		if(bThreeStageReload)
		{
			__NFUN_113__('PrepReload');			
		}
		else
		{
			__NFUN_113__('Reloading');
		}
		return;
	}
	bForce = bForceFire;
	bForceAlt = bForceAltFire;
	bForceFire = false;
	bForceAltFire = false;
	// End:0x6C
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');
		return;
	}
	// End:0x96
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0x155
	if(__NFUN_129__(Instigator.IsHumanControlled()))
	{
		// End:0xE7
		if(__NFUN_129__(HasAmmo()))
		{
			Instigator.Controller.SwitchToBestWeapon();
			// End:0xE0
			if(bChangeWeapon)
			{
				__NFUN_113__('DownWeapon');				
			}
			else
			{
				__NFUN_113__('Idle');
			}
		}
		// End:0x119
		if(__NFUN_130__(Instigator.PressingFire(), __NFUN_178__(__NFUN_195__(), AmmoType.RefireRate)))
		{
			global.ServerFire();			
		}
		else
		{
			// End:0x134
			if(Instigator.PressingAltFire())
			{
				CauseAltFire();				
			}
			else
			{
				Instigator.Controller.StopFiring();
				__NFUN_113__('Idle');
			}
		}
		return;
	}
	// End:0x222
	if(__NFUN_130__(__NFUN_129__(HasAmmo()), Instigator.IsLocallyControlled()))
	{
		// End:0x1CF
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).bAutoSwitchOnEmpty))
		{
			P2Player(Instigator.Controller).SwitchAfterOutOfAmmo();			
		}
		else
		{
			// End:0x206
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToHands(true);
			}
		}
		// End:0x21B
		if(bChangeWeapon)
		{
			__NFUN_113__(NoAmmoChangeState);
			return;			
		}
		else
		{
			__NFUN_113__('Idle');
		}
	}
	// End:0x240
	if(__NFUN_119__(Instigator.Weapon, self))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x258
		if(DoServerFireAgain(bForce))
		{
			global.ServerFire();			
		}
		else
		{
			// End:0x270
			if(DoServerAltFireAgain(bForceAlt))
			{
				CauseAltFire();				
			}
			else
			{
				__NFUN_113__('Idle');
			}
		}
	}
	return;
}
