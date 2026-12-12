Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SwitchToBestWeapon'
exec function SwitchToBestWeapon()
{
	local float rating;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x39
	if(__NFUN_132__(__NFUN_114__(Pawn, none), __NFUN_114__(Pawn.Inventory, none)))
	{
		return;
	}
	StopFiring();
	Pawn.PendingWeapon = Pawn.Inventory.RecommendWeapon(rating);
	// End:0x9C
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0xB2
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return;
	}
	// End:0xF2
	if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), Pawn.Weapon.bDeleteMe))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x141
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon), __NFUN_119__(Pawn.PendingWeapon, none)))
	{
		Pawn.Weapon.PutDown();
	}
	return;
}
