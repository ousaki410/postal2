Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.ParadiseIsLost'
exec function ParadiseIsLost()
{
	local @NULL thisinv;

	// End:0x1E
	if(__NFUN_129__(RecordCheater("ParadiseIsLost", true)))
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
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.HammerWeapon");
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x20A:

	// End:0x252 [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x23B
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x20A;
	}
	return;
}
