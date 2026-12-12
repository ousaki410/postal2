Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ClientWeaponSet'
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
