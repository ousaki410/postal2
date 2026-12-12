Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.ClientWeaponSet'
simulated function ClientWeaponSet()
{
	local bool bOptionalSet;

	Instigator = Pawn(Owner);
	// End:0x27
	if(__NFUN_114__(Instigator, none))
	{
		__NFUN_113__('PendingClientWeaponSet');
		return;		
	}
	else
	{
		// End:0x39
		if(__NFUN_281__('PendingClientWeaponSet'))
		{
			__NFUN_113__('None');
		}
	}
	// End:0x4F
	if(__NFUN_114__(Instigator.Weapon, self))
	{
		return;
	}
	// End:0x84
	if(__NFUN_114__(Instigator.Weapon, none))
	{
		Instigator.PendingWeapon = self;
		Instigator.ChangedWeapon();
		return;
	}
	// End:0xC5
	if(__NFUN_130__(bOptionalSet, __NFUN_130__(Instigator.IsHumanControlled(), PlayerController(Instigator.Controller).bNeverSwitchOnPickup)))
	{
		return;
	}
	// End:0x146
	if(__NFUN_176__(Instigator.Weapon.SwitchPriority(), SwitchPriority()))
	{
		W = Instigator.PendingWeapon;
		Instigator.PendingWeapon = self;
		__NFUN_113__('None');
		// End:0x144
		if(__NFUN_129__(Instigator.Weapon.PutDown()))
		{
			Instigator.PendingWeapon = W;
		}
		return;
	}
	__NFUN_113__('None');
	return;
}
