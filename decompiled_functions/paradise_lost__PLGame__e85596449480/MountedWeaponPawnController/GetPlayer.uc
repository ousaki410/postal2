Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.GetPlayer'
function GetPlayer()
{
	local @NULL ReturnValue;

	// End:0x49
	foreach __NFUN_313__(Class'Engine.Pawn', PlayerPawn)
	{
		// End:0x48
		if(__NFUN_130__(__NFUN_119__(PlayerPawn.Controller, none), PlayerPawn.Controller.bIsPlayer))
		{			
			return PlayerPawn;
		}		
	}	
	return none;
	return;
}
