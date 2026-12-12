Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWGameSPFinal.PostTravel'
event PostTravel()
{
	local @NULL PlayerPawn;

	super(P2GameInfoSingle).PostTravel(PlayerPawn);
	// End:0xD9
	if(InNightmareMode())
	{
		// End:0xD9
		if(__NFUN_129__(InVeteranMode()))
		{
			invadd = PlayerPawn.CreateInventoryByClass(Class'Inventory.RadarInv');
			ppinv = P2PowerupInv(invadd);
			// End:0x84
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(2000))))
			{
				ppinv.SetAmount(2000);
			}
			// End:0xD9
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_129__(ppinv.__NFUN_281__('Operating'))))
			{
				ppinv.bDisplayAmount = false;
				// End:0xD9
				if(TheGameState.bFirstLevelOfDay)
				{
					ppinv.Activate();
				}
			}
		}
	}
	CheckDudeHeadskin();
	return;
}
