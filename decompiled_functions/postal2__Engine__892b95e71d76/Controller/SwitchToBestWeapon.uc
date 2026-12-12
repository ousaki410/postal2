Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.SwitchToBestWeapon'
exec function SwitchToBestWeapon()
{
	local float rating;

	// End:0x16
	if(__NFUN_114__(Pawn.Inventory, none))
	{
		return;
	}
	StopFiring();
	Pawn.PendingWeapon = Pawn.Inventory.RecommendWeapon(rating);
	// End:0x79
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x8F
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return;
	}
	// End:0xB2
	if(__NFUN_114__(Pawn.Weapon, none))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x101
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon), __NFUN_119__(Pawn.PendingWeapon, none)))
	{
		Pawn.Weapon.PutDown();
	}
	return;
}
