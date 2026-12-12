Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_TakeInventory.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	P = FPSPawn(C.Pawn);
	// End:0x95
	if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(InvType, none)))
	{
		thisinv = P.Inventory;
		J0x45:

		// End:0x95 [Loop If]
		if(__NFUN_119__(thisinv, none))
		{
			// End:0x7E
			if(__NFUN_114__(thisinv.Class, InvType))
			{
				P.DeleteInventory(thisinv);
				return true;
			}
			thisinv = thisinv.Inventory;
			// [Loop Continue]
			goto J0x45;
		}
	}
	return false;
	return;
}
