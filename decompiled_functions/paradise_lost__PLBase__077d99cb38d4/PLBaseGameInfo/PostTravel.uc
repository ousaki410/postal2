Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLBaseGameInfo.PostTravel'
event PostTravel()
{
	local @NULL PlayerPawn;

	super.PostTravel(PlayerPawn);
	// End:0xEE
	if(InNightmareMode())
	{
		// End:0xC7
		if(__NFUN_129__(InVeteranMode()))
		{
			invadd = PlayerPawn.CreateInventoryByClass(Class'Inventory.RadarInv');
			ppinv = P2PowerupInv(invadd);
			// End:0x84
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(2000))))
			{
				ppinv.SetAmount(2000);
			}
			// End:0xC7
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_129__(ppinv.__NFUN_281__('Operating'))))
			{
				ppinv.bDisplayAmount = false;
				ppinv.Activate();
			}
		}
		// End:0xEE
		if(InVeteranMode())
		{
			// End:0xED
			foreach __NFUN_313__(Class'Inventory.RadarTargetPickup', Chompy)
			{
				Chompy.__NFUN_279__();				
			}			
		}
	}
	return;
}
