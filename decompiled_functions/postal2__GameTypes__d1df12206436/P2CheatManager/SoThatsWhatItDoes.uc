Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.SoThatsWhatItDoes'
exec function SoThatsWhatItDoes()
{
	local @NULL thisinv;

	// End:0x21
	if(__NFUN_129__(RecordCheater("SoThatsWhatItDoes", true)))
	{
		return;
	}
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.BoxLauncherWeapon");
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x7D:

	// End:0xC5 [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0xAE
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x7D;
	}
	return;
}
