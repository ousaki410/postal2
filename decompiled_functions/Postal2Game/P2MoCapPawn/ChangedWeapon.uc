Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.ChangedWeapon'
function ChangedWeapon()
{
	local @NULL OldWeapon;

	OldWeapon = Weapon;
	// End:0x76
	if(__NFUN_114__(Weapon, PendingWeapon))
	{
		// End:0x39
		if(__NFUN_114__(Weapon, none))
		{
			Controller.SwitchToBestWeapon();
			return;			
		}
		else
		{
			// End:0x5D
			if(Weapon.__NFUN_281__('DownWeapon'))
			{
				Weapon.__NFUN_113__('Idle');
			}
		}
		PendingWeapon = none;
		ServerChangedWeapon(OldWeapon, Weapon);
		return;
	}
	// End:0x8C
	if(__NFUN_114__(PendingWeapon, none))
	{
		PendingWeapon = Weapon;
	}
	Weapon = PendingWeapon;
	// End:0xCC
	if(__NFUN_130__(__NFUN_119__(Weapon, none), __NFUN_154__(int(Level.NetMode), int(NM_Client))))
	{
		Weapon.BringUp();
	}
	PendingWeapon = none;
	Weapon.Instigator = self;
	ServerChangedWeapon(OldWeapon, Weapon);
	// End:0x10D
	if(__NFUN_119__(Controller, none))
	{
		Controller.ChangedWeapon();
	}
	return;
}
