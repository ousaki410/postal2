Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.JerkInYourBox'
exec function JerkInYourBox()
{
	local @NULL invadd;

	// End:0x1D
	if(__NFUN_129__(RecordCheater("JerkInYourBox", true)))
	{
		return;
	}
	invadd = P2Player(Outer).MyPawn.CreateInventory("Inventory.FastFoodInv");
	ppinv = P2PowerupInv(invadd);
	// End:0x83
	if(__NFUN_119__(ppinv, none))
	{
		ppinv.AddAmount(19);
	}
	return;
}
