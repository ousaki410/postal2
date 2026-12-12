Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.PLWeapons'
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
