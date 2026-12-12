Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.ServerChangedWeapon'
function ServerChangedWeapon()
{
	local @NULL OldWeapon;

	// End:0x2A
	if(__NFUN_119__(OldWeapon, none))
	{
		OldWeapon.SetDefaultDisplayProperties();
		OldWeapon.DetachFromPawn(self);
	}
	Weapon = W;
	// End:0x42
	if(__NFUN_114__(Weapon, none))
	{
		return;
	}
	// End:0x5D
	if(__NFUN_119__(Weapon, none))
	{
		Weapon.AttachToPawn(self);
	}
	Weapon.SetRelativeLocation(Weapon.default.RelativeLocation);
	Weapon.SetRelativeRotation(Weapon.default.RelativeRotation);
	// End:0xE2
	if(__NFUN_114__(OldWeapon, Weapon))
	{
		// End:0xC9
		if(Weapon.__NFUN_281__('DownWeapon'))
		{
			Weapon.BringUp();
		}
		Inventory.OwnerEvent('ChangedWeapon');
		return;		
	}
	else
	{
		// End:0x117
		if(__NFUN_119__(Level.Game, none))
		{
			__NFUN_512__(__NFUN_171__(0.1000000, Level.Game.GameDifficulty));
		}
	}
	Inventory.OwnerEvent('ChangedWeapon');
	PlayWeaponSwitch(W);
	Weapon.BringUp();
	return;
}
