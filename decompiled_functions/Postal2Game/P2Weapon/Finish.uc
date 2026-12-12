Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.Finish'
function Finish()
{
	local bool bForce;

	// End:0x1D
	if(__NFUN_130__(NeedsToReload(), HasAmmoFinished()))
	{
		__NFUN_113__('Reloading');
		return;
	}
	bForce = bForceFire;
	bForceAlt = bForceAltFire;
	bForceFire = false;
	bForceAltFire = false;
	// End:0x59
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');
		return;
	}
	// End:0x83
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0x1D0
	if(__NFUN_129__(Instigator.IsHumanControlled()))
	{
		// End:0xD4
		if(__NFUN_129__(HasAmmoFinished()))
		{
			Instigator.Controller.SwitchToBestWeapon();
			// End:0xCD
			if(bChangeWeapon)
			{
				__NFUN_113__('DownWeapon');				
			}
			else
			{
				__NFUN_113__('Idle');
			}
		}
		// End:0x162
		if(__NFUN_130__(__NFUN_119__(AIController(Instigator.Controller), none), Instigator.Controller.__NFUN_281__('Scripting')))
		{
			// End:0x15A
			if(__NFUN_129__(AIController(Instigator.Controller).WeaponFireAgain(AmmoType.RefireRate, true)))
			{
				// End:0x150
				if(bChangeWeapon)
				{
					__NFUN_113__('DownWeapon');					
				}
				else
				{
					__NFUN_113__('Idle');
				}				
			}
			else
			{
				global.ServerFire();
			}
			return;
		}
		// End:0x194
		if(__NFUN_130__(Instigator.PressingFire(), __NFUN_178__(__NFUN_195__(), AmmoType.RefireRate)))
		{
			global.ServerFire();			
		}
		else
		{
			// End:0x1AF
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
	// End:0x29D
	if(__NFUN_130__(__NFUN_129__(HasAmmoFinished()), Instigator.IsLocallyControlled()))
	{
		// End:0x24A
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).bAutoSwitchOnEmpty))
		{
			P2Player(Instigator.Controller).SwitchAfterOutOfAmmo();			
		}
		else
		{
			// End:0x281
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToHands(true);
			}
		}
		// End:0x296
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
	// End:0x2BB
	if(__NFUN_119__(Instigator.Weapon, self))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x2D3
		if(DoServerFireAgain(bForce))
		{
			global.ServerFire();			
		}
		else
		{
			// End:0x2EB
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
