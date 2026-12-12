Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.GetInv'
function GetInv()
{
	local int GroupNum;

	// End:0x16
	if(__NFUN_114__(Pawn.Inventory, none))
	{
		return none;
	}
	Inv = Pawn.Inventory;
	J0x2A:

	// End:0x86 [Loop If]
	if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(__NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), GroupNum), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))))
	{
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x2A;
	}
	return Inv;
	return;
}
