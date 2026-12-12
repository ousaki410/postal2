Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.GameSinglePlayer.PostTravel'
event PostTravel()
{
	local @NULL PlayerPawn;

	// End:0x16
	if(TheyHateMeMode())
	{
		Days[1] = DayBase'GameTypes.DayBase37';
	}
	super.PostTravel(PlayerPawn);
	// End:0x186
	if(InNightmareMode())
	{
		// End:0xCC
		if(InVeteranMode())
		{
			// End:0xC9
			if(TheGameState.bFirstLevelOfDay)
			{
				invadd = PlayerPawn.FindInventoryType(Class'Inventory.RadarInv');
				// End:0x84
				if(__NFUN_114__(invadd, none))
				{
					invadd = PlayerPawn.CreateInventoryByClass(Class'Inventory.RadarInv');
				}
				ppinv = P2PowerupInv(invadd);
				// End:0xC9
				if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(100))))
				{
					ppinv.SetAmount(100);
				}
			}			
		}
		else
		{
			invadd = PlayerPawn.CreateInventoryByClass(Class'Inventory.RadarInv');
			ppinv = P2PowerupInv(invadd);
			// End:0x131
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(2000))))
			{
				ppinv.SetAmount(2000);
			}
			// End:0x186
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_129__(ppinv.__NFUN_281__('Operating'))))
			{
				ppinv.bDisplayAmount = false;
				// End:0x186
				if(TheGameState.bFirstLevelOfDay)
				{
					ppinv.Activate();
				}
			}
		}
	}
	// End:0x1AD
	if(InVeteranMode())
	{
		// End:0x1AC
		foreach __NFUN_313__(Class'Inventory.RadarTargetPickup', Chompy)
		{
			Chompy.__NFUN_279__();			
		}		
	}
	CheckDudeHeadskin();
	return;
}
