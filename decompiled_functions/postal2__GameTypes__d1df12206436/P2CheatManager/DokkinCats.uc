Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.DokkinCats'
exec function DokkinCats()
{
	local @NULL Inv;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("DokkinCats", true)))
	{
		return;
	}
	Inv = Outer.Pawn.Inventory;
	J0x37:

	// End:0xA3 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x67
		if(__NFUN_119__(CatableWeapon(Inv), none))
		{
			CatableWeapon(Inv).ToggleRepeatCatGun(false);
		}
		// End:0x8C
		if(__NFUN_119__(DualCatableWeapon(Inv), none))
		{
			DualCatableWeapon(Inv).ToggleRepeatCatGun(false);
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x37;
	}
	return;
}
