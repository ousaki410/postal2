Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.LotsAPussy'
exec function LotsAPussy()
{
	local int IsTainted;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("LotsAPussy", true)))
	{
		return;
	}
	invadd = P2Pawn(Outer.Pawn).CreateInventory("Inventory.CatInv");
	ppinv = P2PowerupInv(invadd);
	// End:0xBB
	if(__NFUN_119__(ppinv, none))
	{
		i = 0;
		J0x71:

		// End:0xBB [Loop If]
		if(__NFUN_150__(i, 19))
		{
			MakeThis = CatSkins[__NFUN_167__(CatSkins.Length)];
			ppinv.AddAmount(1, Texture(MakeThis),, IsTainted);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x71;
		}
	}
	return;
}
