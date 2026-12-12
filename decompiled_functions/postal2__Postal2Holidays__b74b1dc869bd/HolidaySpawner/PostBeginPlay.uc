Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.HolidaySpawner.PostBeginPlay'
event PostBeginPlay()
{
	local @NULL shuvel;

	super.PostBeginPlay();
	// End:0xFC
	if(P2GameInfoSingle(Level.Game).IsHoliday('SeasonalHalloween'))
	{
		// End:0xFB
		foreach __NFUN_313__(Class'Inventory.ShovelPickup', shuvel)
		{
			// End:0xFA
			if(__NFUN_130__(__NFUN_114__(shuvel.Class, Class'Inventory.ShovelPickup'), __NFUN_129__(shuvel.bForTransferOnly)))
			{
				shuvel.InventoryType = Class'AWPStuff.PitchforkPickup'.default.InventoryType;
				shuvel.PickupMessage = Class'AWPStuff.PitchforkPickup'.default.PickupMessage;
				shuvel.default.InventoryType = Class'AWPStuff.PitchforkPickup'.default.InventoryType;
				shuvel.default.PickupMessage = Class'AWPStuff.PitchforkPickup'.default.PickupMessage;
				shuvel.SetStaticMesh(Class'AWPStuff.PitchforkPickup'.default.StaticMesh);
			}			
		}		
	}
	return;
}
