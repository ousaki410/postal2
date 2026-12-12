Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.EmptyGameInfo.PostTravel'
event PostTravel()
{
	local @NULL PlayerPawn;

	super.PostTravel(PlayerPawn);
	// End:0xAB
	if(InNightmareMode())
	{
		invadd = PlayerPawn.CreateInventoryByClass(Class'Inventory.RadarInv');
		ppinv = P2PowerupInv(invadd);
		// End:0x79
		if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(2000))))
		{
			ppinv.SetAmount(2000);
		}
		// End:0xAB
		if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_129__(ppinv.__NFUN_281__('Operating'))))
		{
			ppinv.Activate();
		}
	}
	return;
}
