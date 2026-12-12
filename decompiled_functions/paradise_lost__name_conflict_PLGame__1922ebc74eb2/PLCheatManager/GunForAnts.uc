Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.GunForAnts'
exec function GunForAnts()
{
	local @NULL thisinv;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("GunForAnts", true)))
	{
		return;
	}
	thisinv = P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'PLInventory.EnsmallenWeaponCheat');
	// End:0x164
	if(__NFUN_119__(thisinv, none))
	{
		Outer.Pawn.PendingWeapon = Weapon(thisinv);
		P2Weapon(Outer.Pawn.PendingWeapon).SetReadyForUse(true);
		// End:0xF1
		if(__NFUN_132__(__NFUN_114__(Outer.Pawn.Weapon, none), Outer.Pawn.Weapon.bDeleteMe))
		{
			Outer.Pawn.ChangedWeapon();
		}
		// End:0x164
		if(__NFUN_130__(__NFUN_119__(Outer.Pawn.Weapon, Outer.Pawn.PendingWeapon), __NFUN_119__(Outer.Pawn.PendingWeapon, none)))
		{
			Outer.Pawn.Weapon.PutDown();
		}
	}
	return;
}
