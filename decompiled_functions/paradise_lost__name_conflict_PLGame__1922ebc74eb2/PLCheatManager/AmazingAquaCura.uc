Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.AmazingAquaCura'
exec function AmazingAquaCura()
{
	local @NULL invadd;

	// End:0x1F
	if(__NFUN_129__(RecordCheater("AmazingAquaCura", true)))
	{
		return;
	}
	invadd = P2Player(Outer).MyPawn.CreateInventory("PLInventory.WaterBottleInv");
	ppinv = P2PowerupInv(invadd);
	// End:0x8A
	if(__NFUN_119__(ppinv, none))
	{
		ppinv.AddAmount(19);
	}
	return;
}
