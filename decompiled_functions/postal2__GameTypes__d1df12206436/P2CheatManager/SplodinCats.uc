Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.SplodinCats'
exec function SplodinCats()
{
	local @NULL Inv;

	// End:0x1B
	if(__NFUN_129__(RecordCheater("SplodinCats", true)))
	{
		return;
	}
	Inv = Outer.Pawn.Inventory;
	J0x38:

	// End:0xA6 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x69
		if(__NFUN_119__(CatableWeapon(Inv), none))
		{
			CatableWeapon(Inv).BounceCat = 0;
		}
		// End:0x8F
		if(__NFUN_119__(DualCatableWeapon(Inv), none))
		{
			DualCatableWeapon(Inv).BounceCat = 0;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x38;
	}
	return;
}
