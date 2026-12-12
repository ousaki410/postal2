Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ACTION_TakeInventoryFromPlayer.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	P = GetPlayerPawn(C);
	// End:0xD2
	if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(InvType, none)))
	{
		thisinv = P.Inventory;
		J0x3D:

		// End:0xD2 [Loop If]
		if(__NFUN_119__(thisinv, none))
		{
			// End:0xBB
			if(__NFUN_114__(thisinv.Class, InvType))
			{
				// End:0x80
				if(__NFUN_114__(P.Weapon, thisinv))
				{
					bWasHands = true;
				}
				P.DeleteInventory(thisinv);
				// End:0xBB
				if(bWasHands)
				{
					P2Player(P.Controller).ToggleToHands(true);
				}
			}
			thisinv = thisinv.Inventory;
			// [Loop Continue]
			goto J0x3D;
		}
	}
	return false;
	return;
}
