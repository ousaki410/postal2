Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.FindInventoryType'
function FindInventoryType()
{
	local Class DesiredClass;

	Inv = Inventory;
	J0x0B:

	// End:0x63 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x34
		if(__NFUN_114__(Inv.Class, DesiredClass))
		{
			return Inv;
		}
		__NFUN_165__(Count);
		// End:0x4C
		if(__NFUN_151__(Count, 5000))
		{
			return none;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x0B;
	}
	return none;
	return;
}
