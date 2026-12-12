Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.BlockMyAss'
exec function BlockMyAss()
{
	local @NULL invadd;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("BlockMyAss", true)))
	{
		return;
	}
	invadd = P2Pawn(Outer.Pawn).CreateInventory("Inventory.BodyArmorInv");
	P2Player(Outer).CommentOnCheating();
	return;
}
