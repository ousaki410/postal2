Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.SeekritWeaponzPls'
exec function SeekritWeaponzPls()
{
	local @NULL thisinv;

	// End:0x21
	if(__NFUN_129__(RecordCheater("SeekritWeaponzPls", true)))
	{
		return;
	}
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.PlagueWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.BoxLauncherWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BetaShotgunWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.MrDKNadeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.FistsWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("P2R.ProtestSignWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.NukeWeapon");
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x1BB:

	// End:0x203 [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x1EC
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x1BB;
	}
	return;
}
