Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.PayLoad'
exec function PayLoad()
{
	local @NULL Inv;

	// End:0x17
	if(__NFUN_129__(RecordCheater("PayLoad", true)))
	{
		return;
	}
	Inv = Outer.Pawn.Inventory;
	J0x34:

	// End:0xAA [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x93
		if(__NFUN_130__(__NFUN_119__(Ammunition(Inv), none), __NFUN_114__(ClipboardAmmoInv(Inv), none)))
		{
			Ammunition(Inv).AmmoAmount = 9999;
			Ammunition(Inv).MaxAmmo = 9999;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x34;
	}
	return;
}
