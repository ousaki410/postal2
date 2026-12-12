Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.JewsForJesus'
exec function JewsForJesus()
{
	local @NULL mycash;

	// End:0x1C
	if(__NFUN_129__(RecordCheater("JewsForJesus", true)))
	{
		return;
	}
	mycash = P2PowerupInv(P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'Inventory.MoneyInv'));
	// End:0x68
	if(__NFUN_119__(mycash, none))
	{
		mycash.AddAmount(4990);
	}
	return;
}
