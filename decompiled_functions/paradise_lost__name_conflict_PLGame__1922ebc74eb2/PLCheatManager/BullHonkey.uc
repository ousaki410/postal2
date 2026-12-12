Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.BullHonkey'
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
