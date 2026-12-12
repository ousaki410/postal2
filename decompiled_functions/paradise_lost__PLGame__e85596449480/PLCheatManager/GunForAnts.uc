Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.GunForAnts'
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
