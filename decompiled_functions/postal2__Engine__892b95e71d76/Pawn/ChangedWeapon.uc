Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.ChangedWeapon'
function ChangedWeapon()
{
	local @NULL OldWeapon;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " BEGin changed weapon "), string(Weapon)), " pending "), string(PendingWeapon)));
	OldWeapon = Weapon;
	// End:0xB4
	if(__NFUN_114__(Weapon, PendingWeapon))
	{
		// End:0x77
		if(__NFUN_114__(Weapon, none))
		{
			Controller.SwitchToBestWeapon();
			return;			
		}
		else
		{
			// End:0x9B
			if(Weapon.__NFUN_281__('DownWeapon'))
			{
				Weapon.__NFUN_113__('Idle');
			}
		}
		PendingWeapon = none;
		ServerChangedWeapon(OldWeapon, Weapon);
		return;
	}
	// End:0xCA
	if(__NFUN_114__(PendingWeapon, none))
	{
		PendingWeapon = Weapon;
	}
	Weapon = PendingWeapon;
	// End:0x129
	if(__NFUN_130__(__NFUN_119__(Weapon, none), __NFUN_154__(int(Level.NetMode), int(NM_Client))))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " bringing up "), string(Weapon)));
		Weapon.BringUp();
	}
	PendingWeapon = none;
	Weapon.Instigator = self;
	ServerChangedWeapon(OldWeapon, Weapon);
	// End:0x16A
	if(__NFUN_119__(Controller, none))
	{
		Controller.ChangedWeapon();
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " END changed weapon "), string(Weapon)), " pending "), string(PendingWeapon)));
	return;
}
