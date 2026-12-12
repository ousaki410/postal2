Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.GetTheJobDone'
exec function GetTheJobDone()
{
	local @NULL thisinv;

	// End:0x1D
	if(__NFUN_129__(RecordCheater("GetTheJobDone", true)))
	{
		return;
	}
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GSelectWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.MP5Weapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.BaseballBatWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.ChainSawWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.DustersWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.FlameWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.SawnOffWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.ShearsWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.AxeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BaliWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.DynamiteWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GrenadeLauncherWeapon");
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x2B4:

	// End:0x2FC [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x2E5
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x2B4;
	}
	return;
}
