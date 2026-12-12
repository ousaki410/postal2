Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.PLWeapons'
exec function PLWeapons()
{
	local @NULL thisinv;

	// End:0x19
	if(__NFUN_129__(RecordCheater("PLWeapons", true)))
	{
		return;
	}
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.BeanBagWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.FGrenadeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.LeverActionShotgunWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.RevolverWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.WeedWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PL_DildoWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PLSwordWeapon");
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x1CE:

	// End:0x216 [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x1FF
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x1CE;
	}
	return;
}
