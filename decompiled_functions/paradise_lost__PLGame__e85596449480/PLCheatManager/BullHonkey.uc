Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.BullHonkey'
exec function BullHonkey()
{
	local @NULL invadd;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("BullHonkey", true)))
	{
		return;
	}
	invadd = P2Player(Outer).MyPawn.CreateInventory("PLInventory.DualWieldInv");
	ppinv = P2PowerupInv(invadd);
	// End:0x83
	if(__NFUN_119__(ppinv, none))
	{
		ppinv.AddAmount(19);
	}
	return;
}
