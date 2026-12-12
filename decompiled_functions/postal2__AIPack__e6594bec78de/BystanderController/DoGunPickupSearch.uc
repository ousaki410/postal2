Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.DoGunPickupSearch'
function DoGunPickupSearch()
{
	local float ColRad;

	// End:0x88
	foreach __NFUN_312__(Class'Engine.WeaponPickup', wpick, ColRad, MyPawn.Location)
	{
		// End:0x87
		if(__NFUN_548__(wpick.Location, MyPawn.Location))
		{
			__NFUN_231__(__NFUN_112__("we need to make him look at the violence rank ", string(wpick)));			
			return wpick;
		}		
	}	
	return none;
	return;
}
